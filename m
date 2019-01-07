From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set man page path correctly
Date: Mon, 07 Jan 2019 04:48:29 +0000
Message-ID: <23601.c451821112@nixpkgs.nixlore.dev>
In-Reply-To: <23601@nixpkgs.nixlore.dev>
References: <23601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23601#issuecomment-451821112
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `manpath -q` can be used instead of `$MANPATH`.
Roughly:
```sh
export MANPATH=$HOME/.nix-profile/share/man:$(manpath -q)
```

I'm not sure how portable it is, though.
