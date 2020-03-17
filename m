From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 17 Mar 2020 04:48:49 +0000
Message-ID: <82634.rc393443218@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc393438554@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc393438554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r393443218
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
> @@ -175,6 +175,13 @@ done
>  printf "}\n"
>  } > "${tmp}"
>  
> +grep "\"\"" "${tmp}"

Of course, `set -e` would not know that there is disk involved, so it won't provide informative error messages by itself. The point of using it is that shell scripts fail for other reasons and they better be failing immediately whenever something unexpected occurs.
