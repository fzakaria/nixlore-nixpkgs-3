From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.org-roam: init at 0.1.2
Date: Fri, 06 Mar 2020 10:49:59 +0000
Message-ID: <80280.rc388836071@nixpkgs.nixlore.dev>
In-Reply-To: <80280.rc388830946@nixpkgs.nixlore.dev>
References: <80280@nixpkgs.nixlore.dev> <80280.rc388830946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80280#discussion_r388836071
X-GitHub-Login: adisbladis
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

@jethrokuan If the package is pulled from melpa all those bit's are automagic.
