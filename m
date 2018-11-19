From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: switch the package installation prefix from `nixos.` to `nixpkgs.`
Date: Mon, 19 Nov 2018 12:45:55 +0000
Message-ID: <50427.c439881130@nixpkgs.nixlore.dev>
In-Reply-To: <50427@nixpkgs.nixlore.dev>
References: <50427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50427#issuecomment-439881130
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently blocked on resolving all the constraints:

1. Keep backward-compatible
2. Not rename the nixos channel
3. Not touch ~/.nix-defexpr
4. Avoid double nixpkgs evaluation on a subset of the old commands

Potential routes I can see:
a. Patch nix-env to alias `nixpkgs` to `nixos` if no `nixpkgs` prefix exists.
b. Help with the channel replacement (I don't know where that is?)
