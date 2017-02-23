From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.16.3 -> 1.17.7 - WIP
Date: Thu, 23 Feb 2017 18:49:05 +0000
Message-ID: <21093.c282083560@nixpkgs.nixlore.dev>
In-Reply-To: <21093@nixpkgs.nixlore.dev>
References: <21093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21093#issuecomment-282083560
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the vendored libraries have hardcoded paths, in particular
```
xkbcommon: ERROR: failed to add default include path /usr/share/X11/xkb
```
It looks like you will have to substitute a xkbcommon build from Nixpkgs, at least.
