From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Sun, 11 Aug 2019 20:02:52 +0000
Message-ID: <66338.c520256082@nixpkgs.nixlore.dev>
In-Reply-To: <66338@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#issuecomment-520256082
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember that I once added the possibility do do root login into the install media via SSH. If the default user is no longer `root` than this is probably no longer needed.

The SSH install workflow would then just be as follows:

1. Set a password (or public key) for user `nixos`
2. Enable SSH daemon
3. Login via `ssh nixos@<target>`
4. Run `sudo -i`

So only password login for normal users is required.
