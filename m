From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make package set extensible
Date: Mon, 18 Jan 2021 17:11:45 +0000
Message-ID: <87299.c762375878@nixpkgs.nixlore.dev>
In-Reply-To: <87299@nixpkgs.nixlore.dev>
References: <87299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87299#issuecomment-762375878
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at the `pythonPackages` set I just realized that most language package sets are build with `lib.makeScope` instead of `lib.makeExtensible`. They function very similar, but `lib.makeScope` automatically provides a `newScope` and `callPackage` function and is specifically made to `Make a set of packages with a common scope`.

Should I update this PR with a `lib.makeScope` version? The changes will be very similar.

Only the first code example from above would change from `perlPackages.extend` to `perlPackages.overrideScope'`, which has the same arguments/effect.
