From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: allow custom nixpkgs path.
Date: Sat, 16 Nov 2019 14:01:26 +0000
Message-ID: <73458.rc347092859@nixpkgs.nixlore.dev>
In-Reply-To: <73458.rc347084708@nixpkgs.nixlore.dev>
References: <73458@nixpkgs.nixlore.dev> <73458.rc347084708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73458#discussion_r347092859
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/nixos-container.pl b/pkgs/tools/virtualization/nixos-container/nixos-container.pl
> @@ -201,10 +203,17 @@ sub writeNixOSConfig {
> [...]
>  
> -        system("nix-env", "-p", "$profileDir/system",
> -               "-I", "nixos-config=$nixosConfigFile", "-f", "$nixenvF",
> -               "--set", "-A", "system") == 0
> -            or die "$0: failed to build initial container configuration\n";
> +        if (defined $nixpkgsPath) {
> +            system("nix-env", "-p", "$profileDir/system",
> +                   "-I", "nixos-config=$nixosConfigFile", "-I", "nixpkgs=$nixpkgsPath",

I considered this, but I'm not very familiar with Perl. Does it allow putting a function's arguments into an array and then passing that? Similar to Python's f(*args).
