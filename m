From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 09:18:48 +0000
Message-ID: <17083.c233576525@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233576525
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 that is odd. `dev` is the default output and is what I'd expect `nix-build -A gd` to return. As far as I know, there's nothing platform specific about how this is handled.

You're probably right about the checksum issue; I see now that the sha256 used here is for the source patch, not whatever `fetchpatch` produces.
