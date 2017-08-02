From: "esthermations" <esthermations@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Wed, 02 Aug 2017 13:01:02 +0000
Message-ID: <10950.c319664866@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-319664866
X-GitHub-Login: esthermations
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just installed NixOS and ran into this issue. It turned out I had installed Steam via `nix-env -i steam` as a regular user and putting override settings in my system-wide config had no effect. 

So I needed to have Steam listed as a system-level package, by including it in `/etc/nixos/configuration.nix`, with the newStdcpp override, by adding this to that file:

```
environment.systemPackages = with pkgs; [ 
    # whatever other packages ...
    (steam.override { newStdcpp = true; })
];
```

You might need to merge that with your current `environment.systemPackages` setting if it's already in there.

Hopefully that helps someone in future. In all my searching for solutions to this issue, I never saw it mentioned that installing via `nix-env` as a regular user might lead to this issue, so there it is.

If there's some way to set the override such that it'll affect a user-installed Steam, that might be a better solution.
