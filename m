From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: init at 20180613
Date: Wed, 13 Jun 2018 03:47:16 +0000
Message-ID: <41893.rc194949308@nixpkgs.nixlore.dev>
In-Reply-To: <41893.patch.f8cd0cbc9c4e@nixpkgs.nixlore.dev>
References: <41893@nixpkgs.nixlore.dev> <41893.patch.f8cd0cbc9c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41893#discussion_r194949308
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix b/pkgs/tools/security/asc-key-to-qr-code-gif/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, testQR ? false, zbar ? null
> +}:
> +
> +assert testQR -> zbar != false;
> +
> +stdenv.mkDerivation rec {
> +  name = "asc-key-to-qr-code-gif-${version}";
> +  version = "e5d517b9fe230b9814458b84a9559358f9a492aa"; # no proper versions

In the case of a project like this with no releases, we typically use the date the commit was made. For example, if the revision was commited on Jun 11, 2017, we'd use 20170611 as the version. This would let us have increasing version numbers when we make updates to the package. 

By the way, it looks like there were a lot more commits today.
