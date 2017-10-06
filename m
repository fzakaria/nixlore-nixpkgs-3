From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi dont react to xbox controller after update to 17.03
Date: Fri, 06 Oct 2017 22:18:04 +0000
Message-ID: <25490.c334883434@nixpkgs.nixlore.dev>
In-Reply-To: <25490@nixpkgs.nixlore.dev>
References: <25490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25490#issuecomment-334883434
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  joystick = mkKodiABIPlugin rec {
    namespace = "peripheral.joystick";
    version = "1.3.2";
    plugin = namespace;

    src = fetchFromGitHub {
      owner = "kodi-game";
      repo = namespace;
      rev = "96171dd32899553ffe8fc775fca66e8df5ff5cf1";
      sha256 = "18m61v8z9fbh4imvzhh4g9629r9df49g2yk9ycaczirg131dhfbh";
    };
```

that works well partialy. I still have to link the addon in my user repository with:

ln -s /nix/store/f3x0r6k6qq79liqvl27z7vgswkgpb6md-kodi-plugin-peripheral.joystick-1.3.2/share/kodi/addons/peripheral.joystick .

but other than that, it seems to work. I think on my test machine I am now in nixos 18.03 (a fresh checkout of git master) but this should be working for 17.03 and 17.10 too cause its all the same kodi version 17.x

@edwtjo could you add to the master repos and maybe look whats wrong with the system-wide kodi directory, why the kodi binary don't find addons in that directory?
