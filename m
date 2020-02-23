From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legit: init at 1.2.0
Date: Sun, 23 Feb 2020 18:51:52 +0000
Message-ID: <75129.rc383028942@nixpkgs.nixlore.dev>
In-Reply-To: <75129.rc383022123@nixpkgs.nixlore.dev>
References: <75129@nixpkgs.nixlore.dev> <75129.rc383022123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75129#discussion_r383028942
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/legit/default.nix b/pkgs/applications/version-management/git-and-tools/legit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    click
> +    clint
> +    crayons
> +    GitPython
> +    six
> +  ];
> +
> +  # Unpin dependency versions.

When i submitted this PR, legit was improperly dumping requirements.txt > install_requires. Removing arbitrary dependency constraints to avoid packaging arbitrary dependency versions seems to be how this is usually handled in nixpkgs. However, this has been corrected in a subsequent release so this can indeed be removed.
