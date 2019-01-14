From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mingw: use current package set for headers
Date: Mon, 14 Jan 2019 05:33:48 +0000
Message-ID: <53605.c453905433@nixpkgs.nixlore.dev>
In-Reply-To: <53605@nixpkgs.nixlore.dev>
References: <53605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53605#issuecomment-453905433
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I didn't comment on this earlier. I accept it's practically harmless and fixes the issue, but I would prefer if we did use `targetPackages` there. After trying it both ways with `linuxHeaders` I think it's better these header-only derivations come from the phase they would be if they were actual libraries. Since this use is for the toolchain which uses them in its runtime libraries, that would be `targetPackages`.

There should be some other way to fix this? I didn't yet investigate the error itself (why I hadn't commented).
