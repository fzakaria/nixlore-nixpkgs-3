From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapQtAppsHook: wrap binaries in libexec
Date: Tue, 16 Jul 2019 22:44:45 +0000
Message-ID: <64720.c512030011@nixpkgs.nixlore.dev>
In-Reply-To: <64720@nixpkgs.nixlore.dev>
References: <64720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64720#issuecomment-512030011
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the test interactively everything works for me
![Screenshot from 2019-07-16 18 44 16](https://user-images.githubusercontent.com/28888242/61334964-bf519180-a7f9-11e9-86f7-2a81f585e322.png)


~What the issue here is that the wrappers fuzzed the `argv0` so the test needs to be adapted~
~* https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/plasma5.nix#L53~

~I'll include a commit for that here.~
