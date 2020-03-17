From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Tue, 17 Mar 2020 15:28:19 +0000
Message-ID: <74942.c600133728@nixpkgs.nixlore.dev>
In-Reply-To: <74942@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#issuecomment-600133728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would just patching `newInterpreterLine` on Darwin to `@coreutils-or-wherever-env-is-on-mac@/bin/env -S $newPath $args` work? `-S` should split the arguments according to man page in [this answer](https://apple.stackexchange.com/questions/297533/does-macos-have-usr-bin-env) so it should work even with multiple arguments. cc @NixOS/darwin-maintainers
