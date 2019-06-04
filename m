From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: 1.0 -> 1.1.1
Date: Tue, 04 Jun 2019 16:23:04 +0000
Message-ID: <62608.r245558974@nixpkgs.nixlore.dev>
In-Reply-To: <62608@nixpkgs.nixlore.dev>
References: <62608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62608#pullrequestreview-245558974
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately the version wasn't updated in `meson.build` - could you include something like this (either with sed or via a real patch)?:
```
postPatch = ''
      sed -iE "s/version: '1.0'/version: '${version}'/" meson.build
    '';
```
I tested that successfully with 1.1-rc3: https://github.com/primeos/nixpkgs-primeos/blob/master/default.nix

(Note: The example only works for version 1.0 but that is on purpose as there are also other version numbers in there that we do not want to change by accident if we use regular expressions.)

**Edit**: And while we're at it, we could also consider enabling the RDP backend:
https://github.com/primeos/nixpkgs-primeos/blob/master/default.nix#L16
