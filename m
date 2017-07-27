From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Thu, 27 Jul 2017 08:26:44 +0000
Message-ID: <27224.c318294732@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-318294732
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that if you simply install kmail with `nix-env -f. -i kmail`, it almost works fine.

All that's needed is to add $kmail/share to `XDG_DATA_DIRS` to make the Settings > Configure KMail menu work.

This small snippet is a workaround for that.
```
XDG_DATA_DIRS="$(dirname "$(dirname "$(realpath "$(type -P kmail)")")")/share:$XDG_DATA_DIRS" kmail
```
