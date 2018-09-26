From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 1.2.4
Date: Wed, 26 Sep 2018 14:10:19 +0000
Message-ID: <46487.rc220578640@nixpkgs.nixlore.dev>
In-Reply-To: <46487.rc217231024@nixpkgs.nixlore.dev>
References: <46487@nixpkgs.nixlore.dev> <46487.rc217231024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46487#discussion_r220578640
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -288,13 +288,13 @@ with pkgs;
> [...]
>    }@args: fetchzip ({
>      inherit name;
> -    url = "https://${domain}/api/v4/projects/${owner}%2F${repo}/repository/archive.tar.gz?sha=${rev}";
> -    meta.homepage = "https://${domain}/${owner}/${repo}/";
> -  } // removeAttrs args [ "domain" "owner" "repo" "rev" ]) // { inherit rev; };
> +    url = "https://${domain}/api/v4/projects/${lib.optionalString (group != null) group+"%2F"}${owner}%2F${repo}/repository/archive.tar.gz?sha=${rev}";
> +    meta.homepage = "https://${domain}/${lib.optionalString (group != null) group+"/"}${owner}/${repo}/";
> +  } // removeAttrs args [ "domain" "owner" "group" "repo" "rev" ]) // { inherit rev; };

More context https://github.com/NixOS/nixpkgs/pull/46977#issuecomment-424722471
