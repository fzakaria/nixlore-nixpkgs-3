From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: update point releases and unify build
Date: Thu, 10 May 2018 13:41:43 +0000
Message-ID: <40277.rc187332710@nixpkgs.nixlore.dev>
In-Reply-To: <40277.rc187281450@nixpkgs.nixlore.dev>
References: <40277@nixpkgs.nixlore.dev> <40277.rc187281450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40277#discussion_r187332710
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +  };
> +
> +in rec {
> +  # We will carry all the supported versions
> +
> +  ansible_2_4 = generic {
> +    version = "2.4.4.0";

Turns out that previously all of them were built with python2, so in order not to change too much at one time, I'll change it to that here as well.
