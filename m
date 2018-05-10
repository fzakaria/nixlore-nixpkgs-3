From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: update point releases and unify build
Date: Thu, 10 May 2018 07:17:48 +0000
Message-ID: <40277.rc187257703@nixpkgs.nixlore.dev>
In-Reply-To: <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
References: <40277@nixpkgs.nixlore.dev> <40277.patch.efbeca76fe78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40277#discussion_r187257703
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ansible/default.nix b/pkgs/tools/admin/ansible/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      license = with licenses; [ gpl3 ] ;
> +      maintainers = with maintainers; [ jgeerds joamaki ];
> +      platforms = with platforms; linux ++ darwin;
> +    };
> +  };
> +
> +in rec {
> +  # I really don't know why we carry so many versions...

We should only have the official supported releases here, which is 2.4 and 2.5 https://docs.ansible.com/ansible/latest/reference_appendices/release_and_maintenance.html?highlight=release#release-status
