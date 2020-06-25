From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] win-dll-link: Fix to look for DLLs in lib/
Date: Thu, 25 Jun 2020 00:00:54 +0000
Message-ID: <38632.c649136003@nixpkgs.nixlore.dev>
In-Reply-To: <38632@nixpkgs.nixlore.dev>
References: <38632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38632#issuecomment-649136003
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm starting this up again and trying to make it work, and I'm finding that the `-L` flags all point to `lib/` directories, but the `.dll` files are in the respective `bin/` directories. I'm not sure if the `.dll`s should also be in the `lib/` directories, or if we should be searching the `bin/` directories, but it seems like the linker is not actually finding any `.dll`s.

To be clear, I checked the state of the `-L` flags that are passed to `ld` by `ld-wrapper`.

Does anyone have guidance? In particular
1. Why are the `.dll` files not showing up in the `lib/` folders. Is this intended behaviour?
1. How are we able to create executables that work (when .dll files are moved into their directory), without passing `-L/path/to/dll/folder/`
1. What should be changed here? Should `.dll`s be added to `lib/` folders? Should we add `-L/something/something/bin` to `NIX_LDFLAGS`? Should we not be trying to find `.dll`s by searching along the -L directories?
