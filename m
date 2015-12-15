From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove PATH assumption from fhs-userenv.
Date: Tue, 15 Dec 2015 13:20:04 +0000
Message-ID: <11710.c164761650@nixpkgs.nixlore.dev>
In-Reply-To: <11710@nixpkgs.nixlore.dev>
References: <11710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11710#issuecomment-164761650
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case was calling this from a systemd service. (I'm running a fuzzer in an environment because the shell script doesn't play nicely with Nix). I suppose it rears it's head in this scenario because the path only has the bare minimum in this case, where as most other times you have bash in your path.
