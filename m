From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] illum: init at 0.4
Date: Thu, 26 Jan 2017 19:35:15 +0000
Message-ID: <22175.c275489345@nixpkgs.nixlore.dev>
In-Reply-To: <22175@nixpkgs.nixlore.dev>
References: <22175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22175#issuecomment-275489345
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently `set -eu -o pipefail` fails on the shell Travis CI is building with. Looks like my `/bin/sh` is actually `bash` (I'm used to having a more lightweight shell for scripts), so probably the build will also fail on my machine after I set `nix.useSandbox`.

I'll try to make the build use `bash` explicitly if I can figure out how.
