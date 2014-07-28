From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only nix store coupled with NPM global installations
Date: Mon, 28 Jul 2014 12:08:28 +0000
Message-ID: <3393.c50330167@nixpkgs.nixlore.dev>
In-Reply-To: <3393@nixpkgs.nixlore.dev>
References: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393#issuecomment-50330167
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that you can change NPM's prefix directory. Something like:

`npm config set prefix '~/mutable_node_modules`.

This allows you to use NPM's global installation.

So it's possible to work around the purely functional model, by redirecting its outputs to somewhere that's not managed by Nix. But I guess it defeats the purpose of using Nix. And not every single software will support these types of configuration changes.

Still I feel it's very clunky having to switch between using `nix-env` for normal global Node packages, and npm for development packages. I guess that's why there's all those porting layers such as "npm2nix".
