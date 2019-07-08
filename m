From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Mon, 08 Jul 2019 15:14:04 +0000
Message-ID: <64262.c509267812@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-509267812
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `PYTHON_EXECUTABLE` is only using to run python from `cmake` during the build. It won't be a problem for a sandboxed build, but we should be patching out this "PATHS /usr/bin /usr/local/bin /usr/pkg/bin" for systems that don't enable sandboxing. Regarding the issue itself, it would be nice to figure out how the wrong python is called and patch that inside the `weechat` derivation, not just in nixos module.
