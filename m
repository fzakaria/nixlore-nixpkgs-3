From: "asppsa" <asppsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Mon, 27 Jan 2020 22:21:46 +0000
Message-ID: <77989.rc371515879@nixpkgs.nixlore.dev>
In-Reply-To: <77989.rc371514241@nixpkgs.nixlore.dev>
References: <77989@nixpkgs.nixlore.dev> <77989.rc371514241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989#discussion_r371515879
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/pure/default.nix b/pkgs/development/interpreters/pure/default.nix
> @@ -40,5 +40,6 @@ stdenv.mkDerivation rec {
>      platforms = with lib.platforms;
>        linux;
>      license = lib.licenses.gpl3Plus;
> +    broken = true;

Pure requires LLVM 3.5 because it's based on the old JIT API that was removed in subsequent versions.
