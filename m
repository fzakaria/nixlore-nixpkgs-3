From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [WIP] PHP: Make the default package more sane
Date: Tue, 17 Mar 2020 19:32:36 +0000
Message-ID: <82794.rc393920744@nixpkgs.nixlore.dev>
In-Reply-To: <82794.rc393905119@nixpkgs.nixlore.dev>
References: <82794@nixpkgs.nixlore.dev> <82794.rc393905119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82794#discussion_r393920744
X-GitHub-Login: etu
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

I would say that the one I provide in this PR is a good enough base, and if you want to build a minimal one you can do that. And a full one would be to add all the extensions to get a full one. And that shouldn't require any compiling so it's fast to build.

And I find the one I provide by default in this PR small enough so we don't need a minimal one in my opinion.

I was thinking about it before though, that's why the minimal flag is there at all :)

But the minimal one has some issues to build it completely minimal. That is if you have a minimal build without `--enable-mysqlnd` you're not able to build `phpPackages.exts.pdo_mysql` because the php used that provides `phpize` needs to be built with `--enable-mysqlnd` to have `mysqlnd.h` available.

This problem could be solved to use a less minimal php to build the extensions and then use a minimal as base for the package used. But then you would end up with both of those in the closure so I'd rather avoid that... :-)
