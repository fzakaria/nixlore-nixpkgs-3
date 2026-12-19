From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bgutil-ytdlp-pot-provider: adopt, add deno support
Date: Sat, 19 Dec 2026 15:17:55 +0000
Message-ID: <603427.rc4988518277@nixpkgs.nixlore.dev>
In-Reply-To: <603427.rc4988485048@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev> <603427.rc4988485048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427#discussion_r4988518277
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
> @@ -69,7 +68,8 @@ buildPythonPackage rec {
>      cd ..
>  
>      mkdir -p $out/share/bgutil-ytdlp-pot-provider/
> -    cp -r server/{build,node_modules} $out/share/bgutil-ytdlp-pot-provider/
> +    cp -r server/{src,build,node_modules,package.json,deno.json,deno.lock} $out/share/bgutil-ytdlp-pot-provider/

Good catch. I tested it by hand with a specific /nix/store/... path and later morphed it into a command with variables. No AI involved.
I fixed the commit description accordingly.
