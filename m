From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 09:02:06 +0000
Message-ID: <65283.rc310503872@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310411173@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310411173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310503872
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +      createHome = true;
> +      home = "/var/lib/x2go";
> +      group = "x2go";
> +    };
> +
> +    security.wrappers.x2gosqliteWrapper = {
> +      source = "${pkgs.x2goserver}/lib/x2go/libx2go-server-db-sqlite3-wrapper.pl";
> +      owner = "root";

This is only setgid so I don't think there is a risk, and that's what the default distribution does everywhere. But to be safe I've changed it to user x2go as well, so let's hope nothing breaks.
