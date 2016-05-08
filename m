From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Sun, 08 May 2016 18:52:03 +0000
Message-ID: <14759.c217739192@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217739192
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's like systemd is not entirely setup when the builder starts depending on the tmp folder.

There is no systemd inside the chroot at that point since we're not even installed it yet.

I experimented with the environment-cleaning approach:
https://github.com/dezgeg/nixpkgs/commit/15e1c6e2da7e75150b25611c74efc8a5dd596b86.
Still needs more testing. It passes the `simple` installer test, but need to verify that things like `nixos-install --chroot` still work sanely etc. Also  I haven't tried to reproduce the original problem myself.
