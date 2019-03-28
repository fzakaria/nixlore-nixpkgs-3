From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Thu, 28 Mar 2019 01:09:07 +0000
Message-ID: <56720.rc269826879@nixpkgs.nixlore.dev>
In-Reply-To: <56720.rc265948647@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.rc265948647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r269826879
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -181,6 +227,10 @@ in
>          local all all              ident
>          host  all all 127.0.0.1/32 md5
>          host  all all ::1/128      md5
> +
> +        ${concatMapStrings (user: ''
> +          local all ${user.name} peer
> +        '') cfg.ensureUsers}

Thanks!
