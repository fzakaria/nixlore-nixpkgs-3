From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow-bin_2: fix tensorboard dependency
Date: Fri, 17 Apr 2020 04:21:55 +0000
Message-ID: <85399.r395151767@nixpkgs.nixlore.dev>
In-Reply-To: <85399@nixpkgs.nixlore.dev>
References: <85399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85399#pullrequestreview-395151767
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I tested this by checking out this PR and running the following:

```console
$ nix-shell -I nixpkgs=./. -p 'python3.withPackages (p: with p; [tensorflow-bin_2])'
...
$ tensorboard  --logdir mylogdir   # this was run in the nix-shell
```

`tensorboard` appears to run fine.

I had noticed the collision of the `tensorboard` binaries before, so I think this fixes it.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
