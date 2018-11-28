From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Wed, 28 Nov 2018 12:28:57 +0000
Message-ID: <51176.c442430044@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442430044
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A hack would be to take `buildPackages` version and replace the strings in it. This would work at least for scripts. For binaries this will not work since the store paths for cross-compiled packages are longer. There we might be able to use a leave a long-enough place holder in the source code that we could replace later.
