From: "ryanartecona" <ryanartecona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: add darwin support
Date: Mon, 10 Oct 2016 03:57:35 +0000
Message-ID: <19402.rc82542112@nixpkgs.nixlore.dev>
In-Reply-To: <19402.rc82533482@nixpkgs.nixlore.dev>
References: <19402@nixpkgs.nixlore.dev> <19402.rc82533482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19402#discussion_r82542112
X-GitHub-Login: ryanartecona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/default.nix b/pkgs/development/tools/vagrant/default.nix
> @@ -110,5 +129,10 @@ in stdenv.mkDerivation rec {
>    postFixup = ''
>      chmod +x "$out/opt/vagrant/embedded/gems/gems/bundler-1.12.5/lib/bundler/templates/Executable"
>      chmod +x "$out/opt/vagrant/embedded/gems/gems/vagrant-$version/plugins/provisioners/salt/bootstrap-salt.sh"
> -  '';
> +  '' +
> +  (stdenv.lib.optionalString stdenv.isDarwin ''

I hoped so, and tried that at first, but no. If I do that, vagrant complains `Failed to find Vagrant!`.

At first that was super confusing for me. That string wasn't even in the vagrant source! Then I found it in the vagrant-installers repo by the same author ([this line](https://github.com/mitchellh/vagrant-installers/blob/master/substrate/launcher/main.go#L85)), which also answered the question for me of "where do these installers come from anyway?". From the looks of that "launcher" program (also, FWIW, you can tell it to print some diagnostics with `VAGRANT_DEBUG_LAUNCHER=1`), I think it requires that `embedded` directory to be at precisely that location relative to that go launcher binary.

Though, TBH, I didn't dig much deeper once I fixed it via the method shown here. If anything, now I'm not quite sure why it works on linux to have `$out/usr/bin/` and `$out/opt/vagrant/embedded/` the way we already did.
