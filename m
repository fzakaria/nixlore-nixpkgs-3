From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: matterbridge service does not allow package to be overriden
Date: Wed, 01 May 2019 21:03:33 +0000
Message-ID: <60269.c488425841@nixpkgs.nixlore.dev>
In-Reply-To: <60269@nixpkgs.nixlore.dev>
References: <60269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60269#issuecomment-488425841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was https://github.com/NixOS/nixpkgs/issues/50476

There were a lot of people who were for *always* adding such an option. Some people agreed with it having to have at least a good reason (including me).

In this particular case you could just use an overlay to change the package:
```nix
{
  nixpkgs.overlays = [(self: super: {
    matterbridge = super.matterbridge.overrideAttrs (old: {
      patches = old.patches or [] ++ [ ... ];
    });
  })];
}
```

And because nothing other than the service depends on that package, this won't cause any rebuilds other than for matterbridge itself.

But if you feel like an option would be worthwhile, feel free to PR it.
