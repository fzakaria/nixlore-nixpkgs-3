From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Mon, 26 Aug 2019 14:08:57 +0000
Message-ID: <67392.c524875381@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-524875381
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, loosely related https://github.com/NixOS/nixpkgs/pull/861/files. The idea is to force create `/bin/foo` symlinks if package attribute name is called `foo`, to minimize surprises.

With this PR, it could be inversed (as a NixOS module) - autocreate "/bin" symlinks based on `pname` and `meta.binPath`.
