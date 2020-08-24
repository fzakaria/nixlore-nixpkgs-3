From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not connect to wpa_supplicant: (nil) - re-trying
Date: Mon, 24 Aug 2020 08:01:30 +0000
Message-ID: <59959.c678973464@nixpkgs.nixlore.dev>
In-Reply-To: <59959@nixpkgs.nixlore.dev>
References: <59959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59959#issuecomment-678973464
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the `userControntrolled` flag did not do anything (that is: it fell back on `/etc/wpa_supplicant.conf`) _unless_ you had any networks defined. And since you manage your networks in `wpa_supplicant.conf`, I think in your case the flag did not influence your setup (please correct me if I'm wrong). Since the flag did not do anything previously, maybe you could disable the flag (i.e. remove it from your config)? 

If you do want the configuration that `userControlled` turns on maybe you can put the configuration that nixos generates in your `wpa_supplicant.conf` yourself? It's not very long, and since you manage the config file yourself already I think this might be the best solution. Nixos generates the following two lines for `wpa_supplicant.conf` when `userControlled` is turned on:

```nix
''
  ctrl_interface=DIR=/run/wpa_supplicant GROUP=${cfg.userControlled.group}
  update_config=1
''
```

So you only have to fill in the group (which is wheel by default, but I changed it to network in my setup). This can be pasted just above your networks if I understand correctly.

Finally, if those two options are not possible for you, and if we want to support your use case, we can revert the changes from 71ea6a9a41f1340e6821812f8b7e331072dbd020. However, I think that's undesirable, as previously the configuration was broken. 

(Unfortunately `wpa_supplicant` does not support multiple configurations, or merging configurations, which would also cleanly solve this problem. That's a feature I'd like to have because that would allow separting your wifi passwords and your wifi config, which is (as far as I can tell) impossible now.)
