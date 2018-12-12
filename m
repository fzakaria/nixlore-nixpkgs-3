From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 12 Dec 2018 14:16:32 +0000
Message-ID: <51566.c446602369@nixpkgs.nixlore.dev>
In-Reply-To: <51566@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#issuecomment-446602369
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally got sudo working - culprit was the `pam_unix.so` module configured wrongly in NixOS (see 04bf65e5ab26634aa5981a4762f70635d129daa0) for a detailed explanation.

This was fixed for sssd only in https://github.com/NixOS/nixpkgs/pull/31969, @dezgeg, @PsyanticY, can you have a look at 04bf65e5ab26634aa5981a4762f70635d129daa0, too?
