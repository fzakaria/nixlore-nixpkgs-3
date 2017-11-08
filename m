From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 10:25:46 +0000
Message-ID: <31381.c342775004@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342775004
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool @Ma27 that you fixed this!

Could you make a few subtle changes? I can't find the node2nix command line instruction that you used to generate the package set. Could you also include a shell script that describes how to regenerate the expressions? This would be useful to allow others to repeat the packaging process.

Another thing I noticed is that you include yet another copy of `node-env.nix` in the package directory. This is strictly not needed since such a copy already exists in the Nixpkgs repository. It would be more space efficient if we reuse it.

You can reuse the existing `node-env.nix` file from the NPM package set, by adding the following parameters to node2nix:

```bash
node2nix -e ../../../development/node-packages/node-env.nix --no-copy-node-env
```

The first parameter specifies the relative path to the existing `node-env.nix` from the NPM package set, the second parameter specifies that we should not copy this file from the `node2nix` toolset.
