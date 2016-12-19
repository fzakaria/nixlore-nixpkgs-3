From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Mon, 19 Dec 2016 02:51:48 +0000
Message-ID: <21273.c267870760@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-267870760
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `>` vs `>>` is a bug.

I might remember wrong, but I think I first tried setting `ino == 0` on all files in the cleanup, but then a more conservative fix is to just remap all inodes from whatever they are in the file-system to a consecutive range starting from 1.

So the question is just whether having a slightly invalid cpio file with `ino == 0` works because nothing really uses this information, or whether a mapping like what this code does, is needed.

I don't remember exactly at which point I had boot issues, and whether they were exactly related to this issue.
