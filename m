From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.bgutil-ytdlp-pot-provider: adopt, add deno support
Date: Sat, 19 Dec 2026 15:11:26 +0000
Message-ID: <603427.rc4988485048@nixpkgs.nixlore.dev>
In-Reply-To: <603427.patch.75258d269dcf@nixpkgs.nixlore.dev>
References: <603427@nixpkgs.nixlore.dev> <603427.patch.75258d269dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603427#discussion_r4988485048
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219151126._RdmFZxLb2PchE3BgjGu9-REQCq9ABTi7JLg9KsxCY4@z>

> diff --git a/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix b/pkgs/development/python-modules/bgutil-ytdlp-pot-provider/default.nix
> @@ -69,7 +68,8 @@ buildPythonPackage rec {
>      cd ..
>  
>      mkdir -p $out/share/bgutil-ytdlp-pot-provider/
> -    cp -r server/{build,node_modules} $out/share/bgutil-ytdlp-pot-provider/
> +    cp -r server/{src,build,node_modules,package.json,deno.json,deno.lock} $out/share/bgutil-ytdlp-pot-provider/

I found another nit, in the commit message example use `${lib.getExe pkgs.deno}`, `${pkgs.deno}` points to the package root and fails

did you actually test that command? or was it AI generated message?
if it was AI, please follow the AI contribution policy
