From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Mon, 10 Jan 2022 19:49:32 +0000
Message-ID: <84803.c1009285791@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-1009285791
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nix/pull/3984 backported what should be the fix to 2.3, and I see [it's in 2.3.16](https://github.com/NixOS/nix/blob/8c5b39875edb3b88f5825cc76d1cae91b3afd130/src/libmain/shared.cc#L186). So apparently that fix is no longer effective?
