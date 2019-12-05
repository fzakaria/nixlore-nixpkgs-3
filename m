From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gertty: init at 1.6.0
Date: Thu, 05 Dec 2019 07:09:18 +0000
Message-ID: <74998.rc354138650@nixpkgs.nixlore.dev>
In-Reply-To: <74998.r327342880@nixpkgs.nixlore.dev>
References: <74998@nixpkgs.nixlore.dev> <74998.r327342880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74998#discussion_r354138650
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gertty/default.nix b/pkgs/development/tools/gertty/default.nix
> @@ -0,0 +1,48 @@
> +{ python3, python3Packages, stdenv }:

- You are using both `python3Packages` and `python3.pkgs`, which are equivalent, you can get rid of one of them.
- You can directly make use of `lib` if you only need that one instead of `stdenv.lib`
