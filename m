From: "yunhao94" <yunhao94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Wed, 23 Dec 2026 07:44:04 +0000
Message-ID: <475517.c7984267984@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7984267984
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still feel it might be better to apply your fix to the lilypond package itself, which also avoids unnecessary rebuilds. You wouldn't need to modify the wrapper anymore to adjust the font list; instead, you can add fonts directly to `fonts.packages` in nix-darwin or `home.packages` in home-manager, just like on Linux. This also keeps things consistent across Linux and macOS.
