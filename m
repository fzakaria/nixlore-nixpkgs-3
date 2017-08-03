From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools: add channel function
Date: Thu, 03 Aug 2017 14:41:40 +0000
Message-ID: <17681.c319989456@nixpkgs.nixlore.dev>
In-Reply-To: <17681@nixpkgs.nixlore.dev>
References: <17681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17681#issuecomment-319989456
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robinvd There is an example usage [here](https://github.com/snabblab/snabblab-nixos/blob/customchannel/jobsets/snabblab.nix#L60-L64).

Basically, it allows to create hydra channels with code like this:

```nix
  pkgs.releaseTools.channel {
    constituents = myPkgsList;
    name = "my-channel";
    src = ./.;
  };

```
