From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kakoune connection breaks due changed TMPDIR inside nix-shell
Date: Sat, 08 Apr 2017 09:23:02 +0000
Message-ID: <24738.c292706208@nixpkgs.nixlore.dev>
In-Reply-To: <24738@nixpkgs.nixlore.dev>
References: <24738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24738#issuecomment-292706208
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround is to set `TMPDIR` to `export TMPDIR=/run/user/$(id -u)` in your shell rc. `/tmp/` is currently not a tmpfs, which `/run/user/<uid>` is.
