From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zstd: add static option
Date: Thu, 31 Oct 2019 20:44:55 +0000
Message-ID: <72069.c548561068@nixpkgs.nixlore.dev>
In-Reply-To: <72069@nixpkgs.nixlore.dev>
References: <72069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72069#issuecomment-548561068
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The regular Makefile based build already builds `libzstd` as shared object and static library in the same tree. A separate `static` output would be very unusual, almost no other package does that.

The purpose of this PR is mostly to get `zstd` to build in the `pkgsStatic` set, where position independent code is disabled and shared libraries don't link.
