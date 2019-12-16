From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 14:34:38 +0000
Message-ID: <75757.c566086950@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#issuecomment-566086950
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it will be pretty obvious if there are some library dependencies that were not provided.

When you don't claim manylinux compatibility, it won't even try to use those wheels and build from source instead. Thus the failure happens during build-time instead of run-time.

> An alternative approach would probably to provide a tailor made _manylinux.py with the manyLinuxPackages that pip then picks up during installation to figure out if manylinux is supported. I am not sure how much effort that would require and if it could work without patching pip (expressions). Idea?

The essential part to achieve that is in this PR.
