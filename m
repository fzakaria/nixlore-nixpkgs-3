From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mopidy fails to load extensions with additional dependencies
Date: Mon, 14 Dec 2015 14:12:17 +0000
Message-ID: <11706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11706
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mopidy fails to load extensions that have additional dependencies. `mopidy-spotify` fails because it depends on `pyspotify`:
```
mopidy[2776]: INFO     Disabled extension spotify: Dependency The 'pyspotify<1.999,>=1.9' distribution was not found and is required by the application not found
```
I guess this is because [only the extension path is added to PYTHONPATH](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/nixos/modules/services/audio/mopidy.nix#L23) and not the path of any sub-dependencies, but I don't know much about Python.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11706
