From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Sat, 17 Aug 2019 14:27:27 +0000
Message-ID: <66725.c522241831@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522241831
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason that `isELF` doesn't use grep is to avoid an expensive call to an external program. `read` etc. are all shell built-ins. This matters when you're iterating through thousands of files (calling grep is roughly 100x slower).
