From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamPlay Compatibility Tools: Proton-GE, Boxtron, Roberta, Luxtorpeda
Date: Thu, 27 Apr 2023 08:35:44 +0000
Message-ID: <73323.c1525126850@nixpkgs.nixlore.dev>
In-Reply-To: <73323@nixpkgs.nixlore.dev>
References: <73323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73323#issuecomment-1525126850
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I may break your config by accident if I change something on my config. I would recommend to just copy that, make it import it as a module (like you import mine) and then you do not have to play around with flakes. If you want to keep a reference to my config and/or to this issue, in case you want to revisit it later.

That's always a risk when using someone's code 😄 
If you never change your username or delete the repository, the code can be pinned to avoid breakage when you move things around:
```nix
{
  proton-overlay = (import flake-compat {
    src = builtins.fetchTarball "https://github.com/Shawn8901/nix-configuration/archive/89235ff5f3eb7f3efbea300ce745807044dd12c4.tar.gz";
  }).defaultNix;
}
```

> i am now exposing that module now properly anyways. so you should now be able to import it as instead referencing my structure as path

This's highly appreciated, thanks for taking the time to do it!
