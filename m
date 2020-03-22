From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc450: enable to default option disable-initial-exec-tls
Date: Sun, 22 Mar 2020 12:08:04 +0000
Message-ID: <82711.rc396086164@nixpkgs.nixlore.dev>
In-Reply-To: <82711.rc396080762@nixpkgs.nixlore.dev>
References: <82711@nixpkgs.nixlore.dev> <82711.rc396080762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82711#discussion_r396086164
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15733,7 +15732,7 @@ in
>    mariadb = callPackage ../servers/sql/mariadb {
>      # As per mariadb's cmake, "static jemalloc_pic.a can only be used up to jemalloc 4".
>      # https://jira.mariadb.org/browse/MDEV-15034

@flokli MariaDB 10.4 not worked with jammaloc 5. Need wait for release 10.5?
Test Mariadb 10.5.1 here - https://github.com/Izorkin/nur-packages/blob/master/default.nix#L12
Builded with jammalloc 5 and pcre2.
