From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Sat, 07 Mar 2020 22:40:23 +0000
Message-ID: <81135.r370792855@nixpkgs.nixlore.dev>
In-Reply-To: <81135@nixpkgs.nixlore.dev>
References: <81135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81135#pullrequestreview-370792855
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine but perhaps it would be more elegant if this could be made into the type of `stateVersion`? Something like (the entirely untested)
```
type =
  let
    notNewerThanNixpkgs = versionAtLeast cfg.release;
  in
    types.addCheck
      (types.strMatching "[[:digit:]]{2}\\.(03|09)")
      notNewerThanNixpkgs
    // {
      name = "nixosVersion";
      description = "NixOS release version";
    };
```

Edit: I have no particular opinion whether future versions should be allowed. But it does feel quite unsafe to set `stateVersion` to a future version which may introduce changes that will affect you.
