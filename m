From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Thu, 09 Oct 2014 04:34:13 +0000
Message-ID: <3661.c58462283@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58462283
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a sense what I just posted addresses my point (3) above, except that the products still have unfree licenses, but we wouldn't need to give Hydra any credentials anymore--it would just need to recognize that building unfree things is okay, but that it can't (publicly) cache the results. Not sure if mainstream Hydra operators are even philosophically okay with letting unfree things onto the Hydra servers, but I'd be willing to run my own that hosts this stdenv until we figure out a way to bootstrap it from entirely free components (which I think might be quite a bit more work but not entirely out of the question).

@edolstra @rbvermaa do you have views on the "build/test-but-don't-publicly-cache" functionality this might need in Hydra?
