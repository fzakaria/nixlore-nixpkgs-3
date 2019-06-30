From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: run ExecStartPost as root (again) to preserve compatibility with secured installs
Date: Sun, 30 Jun 2019 12:34:41 +0000
Message-ID: <63862.rc298832055@nixpkgs.nixlore.dev>
In-Reply-To: <63862.patch.d0a147e841c8@nixpkgs.nixlore.dev>
References: <63862@nixpkgs.nixlore.dev> <63862.patch.d0a147e841c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63862#discussion_r298832055
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -317,104 +317,103 @@ in
> [...]
> -                ) | ${mysql}/bin/mysql -u root -N
> -              '') cfg.ensureUsers}
> -
> -          ''; # */
> +                  '') cfg.ensureUsers}
> +              '';
> +            in
> +              "+${setupScript}";

That small `+` is the bit being flipped to run as root - I guess we should split the reorganization and adding that `+` into 2 separate commits (and maybe add a comment above this line), to make this more readable.
