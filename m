From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Sun, 16 Apr 2017 11:35:06 +0000
Message-ID: <20471.c294347163@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-294347163
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth your version only works if sandboxing is turned off :/
On Sun, Apr 16, 2017 at 01:14 volth <notifications@github.com> wrote:

> exportReferencesGraph and pathsFromGraph could be replaced with something
> like:
>
>       # use instead of "perl ${pkgs.pathsFromGraph} /tmp/xchg/closure", no difference
>       storePaths = toplevel:
>         hostpkgs.runCommand "storepaths" { preferLocalBuild = true; } ''
>           ${hostpkgs.nix}/bin/nix-store -qR ${toplevel} > $out
>         '';
>
>       # use instead of "printRegistration=1 perl ${pkgs.pathsFromGraph} /tmp/xchg/closure", it has valid sizes and hashes
>       dumpDb = toplevel:
>         hostpkgs.runCommand "dumpdb" {
>           preferLocalBuild = true;
>           perlcode = hostpkgs.writeScript "xxx.pl" ''
>             my %storePaths={};
>             open SP, "<${storePaths toplevel}";
>             while (<SP>) {
>               $storePaths{$_} = 1;
>             }
>             close SP;
>
>             open DB, '-|', '${hostpkgs.nix}/bin/nix-store --dump-db' or die $!;
>             while (<DB>) {
>               my $path  = $_;   print $path  if $storePaths{$path};
>               my $hash  = <DB>; print $hash  if $storePaths{$path};
>               my $size  = <DB>; print $size  if $storePaths{$path};
>                           <DB>; print "\n"   if $storePaths{$path};
>               my $count = <DB>; print $count if $storePaths{$path};
>               chomp $count;
>               for (my $i = 0; $i < $count; ++$i) {
>                 my $dep = <DB>; print $dep   if $storePaths{$path};
>               }
>             }
>             close DB;
>           '';
>         } ''
>           ${hostpkgs.perl}/bin/perl $perlcode > $out
>         '';
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-294334169>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP4qrd0QdGkwCOwIzVuflUMMi8TaDks5rwaOygaJpZM4K0Bzn>
> .
>
