From: "simon-andrews" <simon-andrews@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.harlequin-snowflake: init at 0.1.0, harlequin: add snowflake adapter
Date: Tue, 22 Dec 2026 00:13:17 +0000
Message-ID: <596192.rc5009789257@nixpkgs.nixlore.dev>
In-Reply-To: <596192.rc4842394285@nixpkgs.nixlore.dev>
References: <596192@nixpkgs.nixlore.dev> <596192.rc4842394285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596192#discussion_r5009789257
X-GitHub-Login: simon-andrews
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/harlequin-snowflake/default.nix b/pkgs/development/python-modules/harlequin-snowflake/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  # To prevent circular dependency
> +  # as harlequin-snowflake requires harlequin which requires harlequin-snowflake
> +  doCheck = false;
> +  pythonRemoveDeps = [
> +    "harlequin"
> +  ];

Applied.
