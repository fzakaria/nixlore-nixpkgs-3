From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Thu, 06 Sep 2018 04:53:34 +0000
Message-ID: <46103.rc215494517@nixpkgs.nixlore.dev>
In-Reply-To: <46103.patch.a5f08c17e503@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev> <46103.patch.a5f08c17e503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#discussion_r215494517
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-tensorflow.nix b/pkgs/development/haskell-modules/configuration-tensorflow.nix
> @@ -71,6 +95,9 @@ in
>          base bytestring Cabal cryptonite directory filepath HTTP
>          network-uri
>        ];
> +      preConfigure = pkgs.lib.strings.concatStringsSep "\n" (
> +          map (x: "cp ${x} data/$(stripHash ${x})") downloads

Maybe use symbolic links instead of copying the files to prevent duplication.
