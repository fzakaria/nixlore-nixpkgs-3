From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.capstone: 3.0.5.post1 -> 4.0.1, redesign as wrapper package around main capstone package
Date: Sat, 04 Jan 2020 02:47:08 +0000
Message-ID: <76913.rc363011610@nixpkgs.nixlore.dev>
In-Reply-To: <76913.patch.0763a8596002@nixpkgs.nixlore.dev>
References: <76913@nixpkgs.nixlore.dev> <76913.patch.0763a8596002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76913#discussion_r363011610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/capstone/default.nix b/pkgs/development/libraries/capstone/default.nix
> @@ -23,7 +37,7 @@ stdenv.mkDerivation rec {
>      description = "Advanced disassembly library";
>      homepage    = "http://www.capstone-engine.org";
>      license     = stdenv.lib.licenses.bsd3;
> -    platforms   = stdenv.lib.platforms.linux;
> -    maintainers = [ stdenv.lib.maintainers.thoughtpolice ];
> +    platforms   = stdenv.lib.platforms.unix;
> +    maintainers = with stdenv.lib.maintaners; [ thoughtpolice ris ];

```suggestion
    maintainers = with stdenv.lib.maintainers; [ thoughtpolice ris ];
```
