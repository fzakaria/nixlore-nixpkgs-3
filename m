From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {erlang,elixir}/generic-builder: /bin/sh fixes
Date: Tue, 27 Mar 2018 22:34:26 +0000
Message-ID: <37946.rc177592649@nixpkgs.nixlore.dev>
In-Reply-To: <37946.rc177586954@nixpkgs.nixlore.dev>
References: <37946@nixpkgs.nixlore.dev> <37946.rc177586954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37946#discussion_r177592649
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -66,6 +66,8 @@ in stdenv.mkDerivation ({
>  
>    postPatch = ''
>      patchShebangs make
> +    substituteInPlace erts/etc/unix/Install.src  \
> +      --replace "#!/bin/sh" "${stdenv.shell}"

Oh my.. Changed the match to be more precise and didn't update the replacement.. Thank you for catching this!
