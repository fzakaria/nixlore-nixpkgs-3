From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Thu, 24 Oct 2019 01:08:31 +0000
Message-ID: <66978.c545697910@nixpkgs.nixlore.dev>
In-Reply-To: <66978@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#issuecomment-545697910
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it works and can be built with something like:
```shell
nix build '(with import <nixpkgs> { }; nixos { imports = [<nixpkgs/nixos/modules/virtualisation/digital-ocean-image.nix>]; }).digitalOceanImage'
```
Then the resulting file can be uploaded as a custom image via the DO web UI and then used to create a droplet. Though beware that if you plan on using the userdata feature to configure the image (or just in general doing a rebuild/switch), you will need to point it to a channel URL that has these changes merged in, otherwise it will fail when it tries to use nixpkgs without the DO modules.

I'd recommend managing the resulting droplets with nixops or something that makes it easier to pin the channel, but other than that complication it should work fine.
