From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Tue, 21 Aug 2018 01:49:05 +0000
Message-ID: <44896.c414523014@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#issuecomment-414523014
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see. We should probably not do that?

@grahamc This PR is adding a derivation that will only compile if `allowUnfree` is set to true.  The test is testing this derivation, so `allowUnfree` needs to be set to true to actually build it.

As I understand it, it seems like there are two problems:

1. The tests probably shouldn't set `allowUnfree` to true.  If they DO need to do this, it should probably be behind a configuration option (similar to how the ELK tests linked above work).  I am planning on sending a PR to fix this for the virtualbox tests.
2. Even if the tests do set `allowUnfree` to true, cache.nixos.org should either refuse to run them, or not distribute the unfree derivations.  It sounds like you are suggesting that this is also a bug that needs to be fixed.
