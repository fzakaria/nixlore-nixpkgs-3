From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Visual Studio Code editor
Date: Mon, 04 Apr 2016 12:10:44 +0000
Message-ID: <14354.c205269346@nixpkgs.nixlore.dev>
In-Reply-To: <14354@nixpkgs.nixlore.dev>
References: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-205269346
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh noes! The [hydra build for `vscode`](https://hydra.nixos.org/build/34029962) is complaining while trying to download external dependencies with `npm`:

> npm ERR! fetch failed https://registry.npmjs.org/...

I fear that this is by design and that a clean nix derivation may not access external resources, except for what has been defined as inputs (expression parameters + `src` files).

How should this be solved?
The node dependencies are `shrinkwrap`ed, that means the exact versions are specified for each (sub)dependency, which should produce a deterministic build. Is there some way to have `npm` install those dependency and let nix enumerate and hash the whole `node_modules` folder as a `src` dependency?
If there is no workaround, it will have to be repackaged as a binary :(
