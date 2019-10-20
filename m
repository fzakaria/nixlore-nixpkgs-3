From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk_3: init at 3.0.100
Date: Sun, 20 Oct 2019 09:37:25 +0000
Message-ID: <69392.c544236340@nixpkgs.nixlore.dev>
In-Reply-To: <69392@nixpkgs.nixlore.dev>
References: <69392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69392#issuecomment-544236340
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think FHS is a dead end. Even if we could work past the runtime errors, everything is still installed RO, which causes the CreateAppHost target to fail. I'm starting to think that patching the dotnet sources is the only real option. Here is the latest (fully working) netcore3.0 hack:

https://github.com/juselius/nixpkgs/blob/dotnet-sdk-3/pkgs/development/compilers/dotnet/sdk/3.nix
