From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: symlink all programs that do not need wrapping
Date: Thu, 28 Dec 2017 09:01:52 +0000
Message-ID: <33110.c354254602@nixpkgs.nixlore.dev>
In-Reply-To: <33110@nixpkgs.nixlore.dev>
References: <33110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33110#issuecomment-354254602
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When cross-compiling neither bintools is added directly to the path as far as I can see:

    nix-shell /home/bnikolic/oss/nixpkgs -I /home/bnikolic/oss/  -A windows.mingw_w64 --arg crossSystem '(import <nixpkgs/lib>).systems.examples.mingwW64'
    [nix-shell:~]$ env | grep binutils

    [nix-shell:~]$

Instead they the GCC-wrapper symlinks to executables from binutils-wrapper (as far as I can understand things). Presumably this is why the assembler is already symlinked from the plain binutils to the wrapped version ?
