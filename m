From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{pyshark,pylxd,nsenter}: init
Date: Thu, 09 Apr 2020 22:18:59 +0000
Message-ID: <84793.rc406508850@nixpkgs.nixlore.dev>
In-Reply-To: <84793.rc406350810@nixpkgs.nixlore.dev>
References: <84793@nixpkgs.nixlore.dev> <84793.rc406350810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84793#discussion_r406508850
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nsenter/default.nix b/pkgs/development/python-modules/nsenter/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1jr5592pshzn0ck75xb4f8dmcya8vb7x8byp9j7991fy0g5ihsl7";
> +  };
> +
> +  prePatch = lib.optionalString (pythonAtLeast "3.4") ''
> +    sed '/^pathlib$/d' -i requirements.txt # included in std since python 3.4
> +  '';
> +
> +  doCheck = false;

Added a comment on why. The tarball from PyPi does not contain any tests and not disabling checkPhase will result in an error.
