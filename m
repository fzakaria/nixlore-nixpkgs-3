From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: run ExecStartPost as root (again) to preserve compatibility with secured installs
Date: Mon, 01 Jul 2019 01:37:43 +0000
Message-ID: <63862.rc298860805@nixpkgs.nixlore.dev>
In-Reply-To: <63862.rc298832055@nixpkgs.nixlore.dev>
References: <63862@nixpkgs.nixlore.dev> <63862.rc298832055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63862#discussion_r298860805
X-GitHub-Login: aanderse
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

Changes made as requested. Thanks.
