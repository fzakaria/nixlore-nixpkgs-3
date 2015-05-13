From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Wed, 13 May 2015 22:11:27 +0000
Message-ID: <7823.c101832683@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-101832683
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About `ctypes`: the `libffi_config` issue can be solved by adding `ncurses` to the `buildInputs`. The `discover` script finds `libffi` using `pkg-config`. It then builds a test; this fails because the `curses` library cannot be found.
