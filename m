From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add missing dependency on gnugrep
Date: Fri, 10 Jul 2020 15:19:57 +0000
Message-ID: <86662.c656731052@nixpkgs.nixlore.dev>
In-Reply-To: <86662@nixpkgs.nixlore.dev>
References: <86662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86662#issuecomment-656731052
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I don’t see how that changes anything at runtime, since that build script is run in the nix sandbox (inside of `mkDerivation`), so if `grep` was not in `PATH` there this would always have failed
