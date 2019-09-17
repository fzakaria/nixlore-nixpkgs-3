From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mle: init at 1.4.1
Date: Tue, 17 Sep 2019 09:32:37 +0000
Message-ID: <68949.rc325070582@nixpkgs.nixlore.dev>
In-Reply-To: <68949.patch.c7a92135050a@nixpkgs.nixlore.dev>
References: <68949@nixpkgs.nixlore.dev> <68949.patch.c7a92135050a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68949#discussion_r325070582
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mle/default.nix b/pkgs/applications/editors/mle/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "adsr";
> +    repo = "mle";
> +    rev = "v${version}";
> +    sha256 = "1yz6yrnib3k7kg30v2sllc13y328faf8k3nyh1y2s3rinf5fyzs2";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "-llua5.3" "-llua";

Might be worth putting some motivation for these somewhere, did you create this fix yourself or is it from somewhere else
