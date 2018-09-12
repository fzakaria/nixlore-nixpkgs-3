From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd, libndtypes: refactor add support for darwin
Date: Wed, 12 Sep 2018 19:32:21 +0000
Message-ID: <46578.c420770185@nixpkgs.nixlore.dev>
In-Reply-To: <46578@nixpkgs.nixlore.dev>
References: <46578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46578#issuecomment-420770185
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the `configure` script by default chooses `ld` as the linker. I have had this issue in several other builds I am working on. This causes errors because the `Makefile` assumes that `gcc` or `clang` is used for the linker. Additionally `gcc` and `clang` pass the appropriate linking flags to include glibc pthreads etc. Is there a more elegant way to do this? `cc` is symlinked to either `gcc` or `clang` depending on the OS.
