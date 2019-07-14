From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protontricks: init at 1.2.3
Date: Sun, 14 Jul 2019 16:40:54 +0000
Message-ID: <64705.c511217438@nixpkgs.nixlore.dev>
In-Reply-To: <64705@nixpkgs.nixlore.dev>
References: <64705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64705#issuecomment-511217438
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse No problem :blush:. If you run strings on ~/.local/share/Steam/appcache/appinfo.vdf, do you see proton_316_beta in there at all? If you do, I'm thinking that the magic number protontricks uses in the regex might be different on your install.

This script should pull out the magic number, if that's the case:
```python
#!/usr/bin/env nix-shell
#!nix-shell -i python '<nixpkgs>' -A protontricks

import binascii
import os
import re
import struct
import vdf
from pathlib import Path

tool_mapping_name = 'proton_316_beta'

steam_path = os.path.join(Path.home(), '.local/share/Steam/')
appinfo_path = os.path.join(steam_path, 'appcache/appinfo.vdf')

with open(appinfo_path, 'rb') as f:
    vdf_data = f.read().hex()
    appid_regex = '({0})(.{{16}})(.{{8}})'.format(bytes(tool_mapping_name, 'utf-8').hex())

    magic = None
    for match in re.finditer(appid_regex, vdf_data):
        magic = match.group(2)
        app_id = struct.unpack('<I', binascii.unhexlify(match.group(3)))[0]
        print('name: {}, app_id: {}, magic: {}'.format(tool_mapping_name, app_id, magic))

    if magic is None:
        print("Failed to find '{}' in appinfo".format(tool_mapping_name))
```
The magic number used in the regex is: 0002617070696400
