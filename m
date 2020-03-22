From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 11:07:55 +0000
Message-ID: <82711.rc396080762@nixpkgs.nixlore.dev>
In-Reply-To: <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.patch.287a8e28e62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396080762
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15733,7 +15732,7 @@ in
>    mariadb = callPackage ../servers/sql/mariadb {
>      # As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
>      # https://jira.mariadb.org/browse/MDEV-15034

I couldn't find that reference in `MDEV-15034`. It seems more like mariadb simply didn't adapt their code to jemalloc 5:
https://jira.mariadb.org/browse/MDEV-15034?focusedCommentId=106074&page=com.atlassian.jira.plugin.system.issuetabpanels%3Acomment-tabpanel#comment-106074

If this is still broken, we should at least create an issue upstream so it'll ever get fixed.

Also, the [upstream percona issue](https://jira.percona.com/browse/PS-4393) is closed and mentions percona should work with jemalloc 5 just fine.
