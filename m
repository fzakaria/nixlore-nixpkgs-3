From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make it easy to apply kernel patches
Date: Mon, 02 May 2016 04:44:35 +0000
Message-ID: <15095.c216104407@nixpkgs.nixlore.dev>
In-Reply-To: <15095@nixpkgs.nixlore.dev>
References: <15095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15095#issuecomment-216104407
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Oh, if you mean automatically adding or providing `callPackage` scoped to `self`, I think it's sufficient to let the caller do `{ callPackage = callPackageWith self; /* ... other attrs ... */ }` -- that's what I do in this PR for `linuxPackages`.
