From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rfc6555: init at 0.0.0
Date: Wed, 04 Sep 2019 18:40:55 +0000
Message-ID: <67936.c528031724@nixpkgs.nixlore.dev>
In-Reply-To: <67936@nixpkgs.nixlore.dev>
References: <67936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67936#issuecomment-528031724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to allow networking during the `checkPhase`?

No, the nix language still doesn't have a good way for that AFAIK.  Well, you could cheat by creating a separate fixed-output derivation that produces something trivial on success (e.g. an empty file) and doing tests within that, but... there are also good arguments to try avoiding tests that require internet access.  I believe that localhost networking should work fine already (even in the sandbox).
