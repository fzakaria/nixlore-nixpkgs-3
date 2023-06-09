From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: always pass --build, --host to configure
Date: Fri, 09 Jun 2023 09:30:25 +0000
Message-ID: <87909.c1584268047@nixpkgs.nixlore.dev>
In-Reply-To: <87909@nixpkgs.nixlore.dev>
References: <87909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87909#issuecomment-1584268047
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest trying `configurePlatformsByDefault = true;` for your system and try to fix whatever is failing.

`radare2` is a good example that shows `$tool-gcc` (unwrapped) vs `gcc` (wrapped) mismatch. They have to be the same to not break `./configure`. There are a few more issues like that.
