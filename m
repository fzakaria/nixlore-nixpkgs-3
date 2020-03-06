From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Fri, 06 Mar 2020 10:38:24 +0000
Message-ID: <80280.rc388830946@nixpkgs.nixlore.dev>
In-Reply-To: <80280.patch.4663943c0670@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev> <80280.patch.4663943c0670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#discussion_r388830946
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs-modes/manual-packages.nix b/pkgs/applications/editors/emacs-modes/manual-packages.nix
> @@ -110,6 +110,27 @@
> [...]
> +    };
> +    recipe = pkgs.writeText "recipe" ''
> +      (org-roam
> +       :repo "jethrokuan/org-roam"
> +       :fetcher github
> +       :files ("*.el"))
> +    '';
> +    packageRequires = [ dash f s async ];

for when 1.0.0 lands:

```suggestion
    packageRequires = [ dash f s emacsql emacsql-sqlite ];
```
