From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [haskell/generic-builder] windows always has an active library
Date: Tue, 24 Jul 2018 01:18:51 +0000
Message-ID: <43712.c407249009@nixpkgs.nixlore.dev>
In-Reply-To: <43712@nixpkgs.nixlore.dev>
References: <43712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43712#issuecomment-407249009
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be fair, I think the correct solution is to get rid of the `hasActiveLibrary` logic, and just go with `isLibrary`.
The reasoning is as follows:
- `enableStaticLibraries` -> `hasActiveLibrary`
- `enableSharedLibraries` -> `hasActiveLibrary`
- `enableLibraryProfiling` -> `hasActiveLibrary`
and as I outlined above, `!enableStaticLibraries && !enableSharedLibraries && !enableLibraryProfiling` should not imply `!hasActiveLibrary`.
