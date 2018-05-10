From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: update point releases and unify build
Date: Thu, 10 May 2018 09:23:20 +0000
Message-ID: <40277.rc187281450@nixpkgs.nixlore.dev>
In-Reply-To: <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
References: <40277@nixpkgs.nixlore.dev> <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40277#discussion_r187281450
X-GitHub-Login: xeji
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

This will build 2.4 with python3. Ansible doc says:

> Ansible 2.5 and above have support for Python 3. Previous to 2.5, the Python 3 support was considered a tech preview. 

Do we want to use python3 here anyway although it's not officially supported?
