From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: printing hplip: - hp-toolbox (HP Device Manager) broken, needs pkg depends
Date: Tue, 22 Dec 2020 00:17:45 +0000
Message-ID: <37857.c749267011@nixpkgs.nixlore.dev>
In-Reply-To: <37857@nixpkgs.nixlore.dev>
References: <37857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37857#issuecomment-749267011
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steveno  @christianharke @lhindir @codedmart Hello guys, so I have a solution, but its kinda ugly. But it works. Please skip all way to the last paragraph, and then if it works maybe read whole my post.

Thing is - I deleted the printer from CUPS, from this point the **nixos 20.09** started throwing same errors as what you had. Also `scanimage -L` showed no scanner and so on.  I am not strongly knowledgeable with nix, I use it due to lack of effort it requires to run it - I much more use the applications it runs. 

So I gave me a thought that HP might miss something in dependencies, something not mentioned. And I remembered that previously I researched and it was `steam-run`, a script that creates a FHS-compatible environment that runs all games I need, without need to patch any executable (important for steam etc).


**TL;DR** The solution. Inside `environment.systemPackages = with pkgs; [ .... ]; ` block of your configuration.nix, add this line:
`(steam.override { withJava = true; extraPkgs = pkgs: [ mono gtk3 gtk3-x11 libgdiplus zlib glxinfo ]; nativeOnly = true; }).run `

I also have (for printing):
```
services.printing.enable = true;
services.printing.drivers = with pkgs; [ hplipWithPlugin ];
```

and for scanning (my printer is an AiO, and connected to 192.168.2.20):
```
services.avahi.enable = true;
services.avahi.nssmdns = true;
services.avahi.reflector = true;

hardware.sane.enable = true;
hardware.sane.extraBackends = with pkgs; [ hplipWithPlugin ];
hardware.sane.netConf = "192.168.2.20";
```

After `# nixos-rebuild -Q switch`,   do: `$ steam-run hp-setup` and it should find your printer and install it. If you now do `$ scanimage -L` it should also find your printer. Steam-run is only needed to create a connection to printer. For full documentation I created in the past, see "Steam" article and its subparagraph "FHS environment only (aka GOG/Humble)" on nixos.wiki .

Best and happy new year!
