From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_28: init at 1.28rc1
Date: Tue, 22 Dec 2026 05:32:19 +0000
Message-ID: <603867.rc5012187261@nixpkgs.nixlore.dev>
In-Reply-To: <603867.rc5011447002@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev> <603867.rc5011447002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867#discussion_r5012187261
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222053219.cDUQvccTfuo0xqGG7njXnZFqHy_UuURr5BWYjygNCvc@z>

> diff --git a/pkgs/development/compilers/go/1.28.nix b/pkgs/development/compilers/go/1.28.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ];
> +    windows = [
> +      "386"
> +      "amd64"
> +      "arm64"
> +    ];
> +  };
> +  bootstrap = buildPackages.callPackage ./1.26.nix { };

Fair enough, sure

Edit: this caused weirdness (one of our patches is loadbearing maybe?) so draftified for now
