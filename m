From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 02 Feb 2021 09:28:06 +0000
Message-ID: <79303.c771496914@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-771496914
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. Last week I had to pass [a #define to a glibc source file](https://github.com/NixOS/nixpkgs/blob/da3471fc772e123137d01d31b3e35944657c308b/pkgs/development/libraries/glibc/nss-path.patch#L13). I could have spent a few hours figuring out glibc's build system, patch the makefiles and configure scripts, etc. - or just add a line to set `NIX_CFLAGS_COMPILE`.
