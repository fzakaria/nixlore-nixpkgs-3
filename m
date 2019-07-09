From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Tue, 09 Jul 2019 22:41:47 +0000
Message-ID: <64262.c509836785@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-509836785
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we don't need to fix the cmake files, at least not this way. In cmake setup hook we set [1] CMAKE_PREFIX_PATH for each derivation from `buildInputs`. If we look at the cmake documentation [2], the CMAKE_PREFIX_PATH is searched before searching $PATH. So, in principle, everything should be fine as long as we have all necessary dependencies in `buildInputs`. Which we seem to have except for missing `libiconv`.

[1] https://github.com/NixOS/nixpkgs/blob/acb11340749109b49757f7a6b58ff8fa75e03ca3/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L1-L3
[2] https://cmake.org/cmake/help/v3.14/command/find_program.html
