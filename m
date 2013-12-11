From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make stdenv build on Debian Squeeze
Date: Wed, 11 Dec 2013 13:28:32 +0000
Message-ID: <1354.c30319899@nixpkgs.nixlore.dev>
In-Reply-To: <1354@nixpkgs.nixlore.dev>
References: <1354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1354#issuecomment-30319899
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just adding "SHELL=${stdenv.shell} CONFIG_SHELL=${stdenv.shell}" to configureFlags seems to have no effect.

Grepping through the build dir, I've found some hardcoded dependencies in configure script: `/usr/bin/file` and things like `uname`, `arch`, `getsysinfo` etc. `file` is probably not used on linux, and the rest seems to be only used for logging - I can change them with sed, but I'm not sure if it's necessary.
