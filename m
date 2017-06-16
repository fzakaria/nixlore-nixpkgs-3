From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Fri, 16 Jun 2017 10:49:35 +0000
Message-ID: <24986.c308995137@nixpkgs.nixlore.dev>
In-Reply-To: <24986@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#issuecomment-308995137
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the setting application actually runs.

I hardcoded it to execute the specific executable of the settings module, how it was set before stopped settings from starting.

```
      substituteInPlace ./scripts/sokSettings.py \
        --replace "#!/usr/bin/python3" "" \
        --replace "PYTHON_EXECUTABLE," "\"$out/bin/onboard-settings\"" \
        --replace '"-cfrom Onboard.settings import Settings\ns = Settings(False)"' ""
```

This ends up giving us the following:

```
def run():
    GLib.spawn_async(argv=["/nix/store/7qwvy80hj1spg513944lrspwjl2nsrn9-onboard-1.4.1/bin/onboard-settings"
                           ],
                     flags=GLib.SpawnFlags.SEARCH_PATH)
```

---

The issue is the settings application doesn't do anything. It won't change any settings. I'm wondering if it could be related to the fact that the store is considered read only?
