From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:02:01 +0000
Message-ID: <82794.rc393905119@nixpkgs.nixlore.dev>
In-Reply-To: <82794.patch.57b200d48079@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.patch.57b200d48079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393905119
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -86,6 +86,53 @@
> [...]
> +         environment.systemPackages = [
> +           (pkgs.php.buildEnv { exts = pp: with pp.exts; [
> +             gd
> +             pdo_mysql
> +             pdo_pgsql
> +           ]; })
> +         ];
> +       </programlisting>

Would it make sense to provide e.g. a `phpMinimal` or a `phpExtended` (with opinionated extensions) or even a `phpFull`?
