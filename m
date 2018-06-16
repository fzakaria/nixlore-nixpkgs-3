From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lice: init at 0.4
Date: Sat, 16 Jun 2018 19:49:51 +0000
Message-ID: <42108.rc195910753@nixpkgs.nixlore.dev>
In-Reply-To: <42108.patch.78a7e249e08f@nixpkgs.nixlore.dev>
References: <42108@nixpkgs.nixlore.dev> <42108.patch.78a7e249e08f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42108#discussion_r195910753
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lice/default.nix b/pkgs/tools/misc/lice/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  package = "lice";
> +  version = "0.4";
> +  name = "${package}-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "licenses";
> +    repo = "lice";
> +    rev = "71635c2544d5edf9e93af4141467763916a86624";

Please use the tag corresponding to the release. In this case `rev = version` should work.
