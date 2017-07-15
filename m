From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Sat, 15 Jul 2017 10:37:48 +0000
Message-ID: <27379.c315525672@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315525672
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use these script to test my code


    git diff upstream/master --summary | cut -d '/' -f 4 - | xargs -i ./tstpy.sh {} 2>/dev/null


tstpy.sh


    NAME=$1

    echo ${NAME}

    nix-shell --run 'echo 2.7 Done' -I nixpkgs=/nix/nixpkgs -p python27Packages.${NAME}
    nix-shell --run 'echo 3.6 Done' -I nixpkgs=/nix/nixpkgs -p python36Packages.${NAME}
