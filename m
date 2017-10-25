From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmplayer: fix desktop file exec
Date: Wed, 25 Oct 2017 08:12:05 +0000
Message-ID: <30784.c339250617@nixpkgs.nixlore.dev>
In-Reply-To: <30784@nixpkgs.nixlore.dev>
References: <30784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30784#issuecomment-339250617
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this only patches a single line, how about using sed in postPatch like this instead:

```nix
postPatch = ''
  sed -i src/kmplayer.desktop \
    -e "s,^Exec.*,Exec=$out/bin/kmplayer -qwindowtitle %c %i %U,"
'';
```

It's much easier to read if everything needed is directly inside the nix expression.

Note: The sed bit above is untested but should be close to working.
