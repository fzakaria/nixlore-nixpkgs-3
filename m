From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Wed, 08 Mar 2017 01:50:21 +0000
Message-ID: <23601.c284921002@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-284921002
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding something like the following to `$HOME/.nix-profile/etc/profile.d/nix.sh` should fix the issue you encountered:

    if [ "$MANPATH" ]; then
      export MANPATH=$HOME/.nix-profile/share/man:$MANPATH
    fi

I am not sure if this is really the best way to address this though.
