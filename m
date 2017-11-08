From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: replace npm2nix with node2nix
Date: Wed, 08 Nov 2017 11:54:55 +0000
Message-ID: <31381.c342795877@nixpkgs.nixlore.dev>
In-Reply-To: <31381@nixpkgs.nixlore.dev>
References: <31381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31381#issuecomment-342795877
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.: I added the used command in a coment above the 'import ./node.nix' expression, however a shell script might be way better...

2.: ah, didn't know about this option, so :+1: for deduplication!

> On 8. Nov 2017, at 11:25 AM, Sander van der Burg <notifications@github.com> wrote:
>
> Very cool @Ma27 that you fixed this!
>
> Could you make a few subtle changes? I can't find the node2nix command line instruction that you used to generate the package set. Could you also include a shell script that describes how to regenerate the expressions? This would be useful to allow others to repeat the packaging process.
>
> Another thing I noticed is that you include yet another copy of node-env.nix in the package directory. This is strictly not needed since such a copy already exists in the Nixpkgs repository. It would be more space efficient if we reuse it.
>
> You can reuse the existing node-env.nix file from the NPM package set, by adding the following parameters to node2nix:
>
> node2nix -e ../../../development/node-packages/node-env.nix --no-copy-node-env
> The first parameter specifies the relative path to the existing node-env.nix from the NPM package set, the second parameter specifies that we should not copy this file from the node2nix toolset.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
