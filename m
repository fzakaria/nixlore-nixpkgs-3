From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsi686Linux.cmake: compile with _FILE_OFFSET_BITS=64 for 32-bit targets
Date: Mon, 09 May 2022 17:13:43 +0000
Message-ID: <87704.c1121362708@nixpkgs.nixlore.dev>
In-Reply-To: <87704@nixpkgs.nixlore.dev>
References: <87704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87704#issuecomment-1121362708
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`_FILE_OFFSET_BITS=64` should be set for all builds, not only `cmake`s

Without `FILE_OFFSET_BITS=64`, `readdir()` does not work on `9p` and `virtiofs` filesystems when guest is 32 bit and host is 64 bit
because `.d_off` in `struct dirent` does not fit into 32 bit and `readdir()` fails with `EOVERFLOW` when it should success
