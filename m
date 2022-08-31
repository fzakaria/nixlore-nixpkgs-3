From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Wed, 31 Aug 2022 19:21:31 +0000
Message-ID: <73323.c1233330643@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1233330643
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is possible, but it would be really cool if the NixOS Steam module could support this out of the box, something along the lines of: 

```nix
programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    extraCompatPackages = with pkgs; [
        boxtron
        luxtorpeda
        proton-ge
    ];
};
```

Which would then populate `STEAM_EXTRA_COMPAT_TOOLS_PATHS` system wide with `${boxtron};${luxtorpeda};${proton-ge}` etc etc.

Unfortunately I'm not familiar enough with modules and the trickier nix stuff to know if this is feasible or how to do it. I mean, just putting a simple line to fix the environmental variables underneath it is easy enough, but it would be nice if a solution like this could be provided out of the box for people not in the know.
