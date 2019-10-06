From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel fails to build java-tutorial project
Date: Sun, 06 Oct 2019 12:10:05 +0000
Message-ID: <70219.c538740889@nixpkgs.nixlore.dev>
In-Reply-To: <70219@nixpkgs.nixlore.dev>
References: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219#issuecomment-538740889
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 That's a good idea but not feasible in practice (or I did not found the solution yet). I don't know how we can detect that the `WORKSPACE` uses direct (or indirect) repositories which contains pre-build binaries which are not compatible with nixos. We'll have to unpack all `http_archive` manually, look for binaries / libraries, and pass a sanity check on them.
