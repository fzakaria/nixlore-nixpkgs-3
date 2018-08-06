From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: implement `config.permittedUnfreePackages`
Date: Mon, 06 Aug 2018 15:21:15 +0000
Message-ID: <44518.c410745587@nixpkgs.nixlore.dev>
In-Reply-To: <44518@nixpkgs.nixlore.dev>
References: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518#issuecomment-410745587
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do this via allowUnfreePredicate right now:

```
let permittedUnfreePackages = [ ... ];
in {
  allowUnfreePredicate = pkg: builtins.elem pkg permittedUnfreePackages;
}
```

I dunno if it's worth doing here. I guess for consistency with insecure packages it does make sense.

I also still have open https://github.com/NixOS/nixpkgs/pull/43672 to try to standardize these config options a bit. I still haven't figured out how to fix the eval error yet though.
