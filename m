From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson does not detect boost correctly
Date: Mon, 11 Feb 2019 02:38:51 +0000
Message-ID: <55409.c462206548@nixpkgs.nixlore.dev>
In-Reply-To: <55409@nixpkgs.nixlore.dev>
References: <55409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55409#issuecomment-462206548
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I investigated, and as you found out, the problem is that they assume that on a darwin system, the multi-threaded libraries will be found with a `-mt` suffix. That is not true for the ones as packaged in nixpkgs, so it fails.

An easy fix is to override the derivation to put symbolic links with the `-mt` suffix next to the original `.dylib`. And indeed I might message them to see if they can make this process less opinionated.
