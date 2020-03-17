From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad-unstable-small: init to build kicad-unstable's base on hydra
Date: Tue, 17 Mar 2020 04:32:38 +0000
Message-ID: <82634.rc393439729@nixpkgs.nixlore.dev>
In-Reply-To: <82634.rc393438554@nixpkgs.nixlore.dev>
References: <82634@nixpkgs.nixlore.dev> <82634.rc393438554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82634#discussion_r393439729
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/update.sh b/pkgs/applications/science/electronics/kicad/update.sh
> @@ -175,6 +175,13 @@ done
>  printf "}\n"
>  } > "${tmp}"
>  
> +grep "\"\"" "${tmp}"

i'm fairly unfamiliar with `set -e`, looks like that wouldn't convey that the error is most likely caused by running out of space
