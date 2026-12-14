From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Mon, 14 Dec 2026 19:51:28 +0000
Message-ID: <528046.rc4919227275@nixpkgs.nixlore.dev>
In-Reply-To: <528046.rc4899656545@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.rc4899656545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4919227275
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ]))
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  postInstallCheck = ''
> +    # The tests assume Git initializes repositories with a main branch.
> +    export GIT_CONFIG_GLOBAL=$(mktemp)

Good feedback! Now applied
