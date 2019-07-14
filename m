From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sun, 14 Jul 2019 14:26:53 +0000
Message-ID: <64705.c511207353@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511207353
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MetaDark I built & installed `protontricks` on my stable NixOS system, ran the program, selected a game, and got the following error:
>
> ```
> ~> protontricks --gui
> Traceback (most recent call last):
>   File "/nix/store/6slrbp5hb8ijd5gv7fb6k80jmp8g3176-protontricks-1.2.2/bin/.protontricks-wrapped", line 11, in <module>
>     sys.exit(main())
>   File "/nix/store/6slrbp5hb8ijd5gv7fb6k80jmp8g3176-protontricks-1.2.2/lib/python3.7/site-packages/protontricks/cli.py", line 178, in main
>     steam_path=steam_path, steam_apps=steam_apps, appid=steam_app.appid
>   File "/nix/store/6slrbp5hb8ijd5gv7fb6k80jmp8g3176-protontricks-1.2.2/lib/python3.7/site-packages/protontricks/steam.py", line 356, in find_proton_app
>     steam_path=steam_path, steam_apps=steam_apps, appid=appid)
>   File "/nix/store/6slrbp5hb8ijd5gv7fb6k80jmp8g3176-protontricks-1.2.2/lib/python3.7/site-packages/protontricks/steam.py", line 317, in find_steam_proton_app
>     proton_appid = re.search(appid_regex, appinfo).group(2)
> AttributeError: 'NoneType' object has no attribute 'group'
> ```
>
> I have never used `protontricks` before so I'm not sure where things went wrong. On the plus side when I launched `protontricks` it showed me my steam library which is using proton.
>
> Any thoughts?

Hmm I haven't run into that issue before. It looks like it's failing to find the proton app for the given app id. It first looks in ~/.local/share/Steam/config/config.vdf and then tries to read from ~/.local/share/Steam/appcache/appinfo.vdf. It seems to be failing there because a regex on appinfo returns no results.

What is the output if you try to run the following?
```python
#!/usr/bin/env nix-shell
#!nix-shell -i python '<nixpkgs>' -A protontricks

import vdf
import os
from pathlib import Path
from pprint import pprint

config_file = os.path.join(Path.home(), '.local/share/Steam/config/config.vdf')

with open(config_file) as f:
    vdf_data = vdf.load(f)
    pprint(vdf_data["InstallConfigStore"]["Software"]["Valve"]["Steam"].get("ToolMapping"))
    pprint(vdf_data["InstallConfigStore"]["Software"]["Valve"]["Steam"].get("CompatToolMapping"))
```
