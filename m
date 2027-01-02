From: "thomasPeelmanUCLL" <thomasPeelmanUCLL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add OpenSSL 3 to the wrapper library path
Date: Sat, 02 Jan 2027 16:31:04 +0000
Message-ID: <610664.c8311396372@nixpkgs.nixlore.dev>
In-Reply-To: <610664@nixpkgs.nixlore.dev>
References: <610664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610664#issuecomment-8311396372
X-GitHub-Login: thomasPeelmanUCLL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS x86_64 with:

```bash
nix build --impure github:thomasPeelmanUCLL/nixpkgs/vscode-copilot-openssl3#vscode
./result/bin/code --user-data-dir=/tmp/vscode-openssl-clean
```

The Copilot model list loads successfully. The `copilot-runtime` process has:

```text
LD_LIBRARY_PATH=/nix/store/...-libdbusmenu-glib-16.04.0/lib:/nix/store/...-openssl-3.5.10/lib
```

No manual `LD_LIBRARY_PATH` export was used.
