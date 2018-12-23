From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix rpath for native modules
Date: Sun, 23 Dec 2018 15:34:01 +0000
Message-ID: <52419.c449643994@nixpkgs.nixlore.dev>
In-Reply-To: <52419@nixpkgs.nixlore.dev>
References: <52419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52419#issuecomment-449643994
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's a problem with RPATH since patching in systemd and fontconfig into the RPATH allows it to work. autoPatchelfHook doesn't do it automatically since it doesn't even seem to be required though it does exist when I run ldd. `libsystemd.so.0` only seems to be needed somewhere after the patching.

original ldd output: https://pastebin.com/raw/Px8PAbsT

after build: https://pastebin.com/raw/ugiykiWU
