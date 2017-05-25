From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] One way to do other types of services
Date: Thu, 25 May 2017 18:28:44 +0000
Message-ID: <26075.c304086685@nixpkgs.nixlore.dev>
In-Reply-To: <26075@nixpkgs.nixlore.dev>
References: <26075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26075#issuecomment-304086685
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My main question for feedback is how do we expose this sort of thing? I was thinking of something like the following:

```nix
{
  dockerServices = config: (import ./nixos/lib/eval-config.nix {
    modules = [ config ];
  }).config.system.build.toplevel-docker;
}
```

But it feels a bit awkward to then stick `dockerServices` in `all-packages.nix`. I really just want to be able to call a function, pass in some service config, and get out a nice baked container image (or several). Same with `trivialServices` for simple shell launchers.

I imagine `nix-darwin` would consume it differently.

Another question is how to warn people if they decide to specify useless config in there. Someone could write `networking.firewall.enable = true` inside the config block they pass to `dockerServices` but it would just be ignored. I'd rather the user be warned not to use irrelevant config. I could do as @edolstra said in the other ticket and only selectively include modules based on some meta tag, but I liked the laziness of not doing that.
