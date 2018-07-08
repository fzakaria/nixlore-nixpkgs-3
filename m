From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: passthru image name and tag
Date: Sun, 08 Jul 2018 13:06:58 +0000
Message-ID: <43135.c403286581@nixpkgs.nixlore.dev>
In-Reply-To: <43135@nixpkgs.nixlore.dev>
References: <43135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43135#issuecomment-403286581
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can:
```
nix-repl> with (dockerTools.examples.redis); "${imageName}:${imageTag}"
"redis:latest"
```
Is it what you are trying to do?

Exposing them with `passthru` just means they are not passed to the builder and not taken into account by the hash calculation.
