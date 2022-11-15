From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Tue, 15 Nov 2022 10:28:06 +0000
Message-ID: <79303.c1315107551@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1315107551
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, Nixpkgs is about building the software even if upstream build system assumes too much, not about making the packagers suffer because upstream developers can't be bothered.

Also it looks like `CMAKE_INCLUDE_PATH` could have solved the problem on its own. Nixpkgs should assume that if you add packages to `buildInputs` you want them available to the compiler, otherwise nothing will work with an amount of effort that is anywhere near acceptable.
