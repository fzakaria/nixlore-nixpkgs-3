From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 23:40:00 +0000
Message-ID: <51797.c446016704@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-446016704
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I see my comment about `NIXOS_EXTRA_MODULE_PATH` has resulted in you making a PR about it, nicely done. I have tried a few things, but none of the alternatives I could come up were satisfactory. I doubt `NIXOS_EXTRA_MODULE_PATH` would be safe to use, because surely it is being used by something or it would not exist, and I would then not be able to use that something with my configuration, because it would overwrite my lib setting.

The best alternative would need to add an extra argument at all call sites of `eval-config.nix`, which I am afraid will be too error prone. However the issue about purity and what the flexibility I would like to see in my configuration have made me rethink the issue. Using `NIX_PATH` to supply arguments to a configuration is not what it is intended for, but rises out of a lack of another way to do it. I guess what I want is an optional extra layer before `eval-config.nix` where I would be able to set everything the way I want it. Depending on how you set things, this extra layer would be pure or impure. Right now my configuration is dependent on the environment and hence impure, but such an extra layer could make it completely pure again. To be clear, it would not be like that extra layer would be applied to all configurations, instead it should become part of the configuration somehow. For example, the configuration could be changed from only being allowed to be a module, but it might also be a setup file that would modify the argument set passed to `eval-config.nix`, not sure how exactly, I am just brainstorming. It would allow me to say things about my setup that I am now unable to do just through `config`, like overwriting `lib` for my config.

I will be closing this PR, because I no longer see it as the best course of action.
