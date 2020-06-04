From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] np2kai: init at 0.86rev22
Date: Thu, 04 Jun 2020 14:58:30 +0000
Message-ID: <68328.c638905303@nixpkgs.nixlore.dev>
In-Reply-To: <68328@nixpkgs.nixlore.dev>
References: <68328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68328#issuecomment-638905303
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already lying around for some time, sorry for this. It is a bit hard to follow, guess that is the reason why.

My feedback so far:
* Is there a reason to still support SDL v1?
* The derivation does a lot of manual stuff, like using `install`, autogen/configure and individual make files, while the upstream documentation simply uses cmake with a few flags. Is there a reason to not use cmake with the default flags and commands?

**Edit** I see, cmake was just added recently and is not part of rev.22. In this case it might make sense to use the current master version with cmake instead. There haven't been to many other changes either.
