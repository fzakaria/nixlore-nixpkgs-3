From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Mon, 08 Jun 2020 22:42:23 +0000
Message-ID: <87258.c640925239@nixpkgs.nixlore.dev>
In-Reply-To: <87258@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#issuecomment-640925239
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/sh` exists because POSIX requires it.

On Linux in the sandbox `/bin/sh` is mapped to a minimal busybox shell (this is done as a configure argument defined in the `nixpkgs.nix` derivation). On macOS the sandbox explicitly allows access to system `/bin/sh` since it doesn't support remapping paths (system `/bin/sh` here is Bash 3.2.57 running in sh compatibility mode).
