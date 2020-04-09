From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 17:08:49 +0000
Message-ID: <84793.rc406350728@nixpkgs.nixlore.dev>
In-Reply-To: <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.patch.d70977dc29e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406350728
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  prePatch = lib.optionalString (pythonAtLeast "3.4") ''
> +    sed '/^pathlib$/d' -i requirements.txt # included in std since python 3.4
> +  '';
> +
> +  doCheck = false;
> +}

add meta section
