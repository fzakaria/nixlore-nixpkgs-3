From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 04 Nov 2019 10:33:05 +0000
Message-ID: <43795.c549296194@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-549296194
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> SDL based executables finally build. They don't necessarily run well yet

This often happens if the system's `nixpkgs` is different from the `nixpkgs` used to build an SDL2 executable. This is the classic "OpenGL problem" - the driver you have must be based on the same nixpkgs. Presumably it's due to some dynamic dependency needing to be common between the driver and the SDL application. May be worth exploring that.
