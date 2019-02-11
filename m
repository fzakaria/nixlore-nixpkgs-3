From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua generate nix packages from luarocks
Date: Mon, 11 Feb 2019 06:40:26 +0000
Message-ID: <54978.c462230798@nixpkgs.nixlore.dev>
In-Reply-To: <54978@nixpkgs.nixlore.dev>
References: <54978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54978#issuecomment-462230798
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto you can remove the first warning by doing something like this before calling luarocks:
```sh
export HOME=$(pwd)
export USER=$(id -un)
```

On the second issue, I believe you'd need to create a Luarocks configuration file in the builder, with `rocks_trees` set to point to the rocks trees of the dependencies.
