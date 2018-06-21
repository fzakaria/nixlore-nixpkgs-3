From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opensmtpd dovecot fix backport
Date: Thu, 21 Jun 2018 10:07:15 +0000
Message-ID: <42168.c399048936@nixpkgs.nixlore.dev>
In-Reply-To: <42168@nixpkgs.nixlore.dev>
References: <42168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42168#issuecomment-399048936
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. I checked validity by building it with a defined `tag_char` and verifying it builds, and I must have been too tired to notice it wasn't a patch, and thus would fail silently if it no longer applied… sorry! Thanksfully there hasn't been a bump of 18.03 yet, so it's still time to fix this before anyone gets burned, hopefully.

I've opened #42322 to fix it, by backporting the `Return-Path` fix to 6.0.2p1 instead of trying to repair `tag_char`. Sorry for the mistake!
