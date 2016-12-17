From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS stage-2 fails cryptically when invoked with /proc but without /run
Date: Sat, 17 Dec 2016 08:47:46 +0000
Message-ID: <21224.c267751172@nixpkgs.nixlore.dev>
In-Reply-To: <21224@nixpkgs.nixlore.dev>
References: <21224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21224#issuecomment-267751172
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If stage1 fails to mount /run, stage2 now makes not attempt to retry this, from what I saw in line https://github.com/NixOS/nixpkgs/commit/6efcfe03ae4ef426b77a6827243433b5296613a4#diff-f9e70a348805ea9c8d0741890518e1d4L117 this is probably ok, but could explains why it work out before.
