From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual > Sec 11.6 Networking needs clarification
Date: Sun, 10 Feb 2019 07:46:16 +0000
Message-ID: <55503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55503
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Networking section in the Manual needs clarification:

> NixOS lets you specify networks for wpa_supplicant declaratively:
> 
> ```
> networking.wireless.networks = {
>   echelon = {
>     psk = "abcdefgh";
>   };
>   "free.wifi" = {};
> }
> ```

- First, is the network's SSID (ie. name) "Echelon"?
- If so, why do we write `"free.wifi" = {}`? Why is there a difference between the first declaration (no quotes) and the second declaration (quotes around free.wifi)?
- In the interest of clarity, replace "psk" with "password", something that all people understand.
- Where do TKIP and AES fit into this? Users will want to know. If they don't need it, explain why. These terms have become hard-boiled into our vocabulary for wireless networking. Their absence is confusing.

> Be aware that keys will be written to the nix store in plaintext! When no networks are set, it will default to using a configuration file at /etc/wpa_supplicant.conf. You should edit this file yourself to define wireless networks, WPA keys and so on (see wpa_supplicant.conf(5)). 
- If we are supposed to create network connections in configuration.nix, why does the Manual turn around and say "You should edit this file yourself to define wireless networks..."? Confusing! Explain why or what the advantage is or a usage scenario. This literally makes no sense, given the previous instructions. The entire point of NixOS is to manage things from the .nix file.

> If you are using WPA2 the wpa_passphrase tool might be useful to generate the wpa_supplicant.conf.
> 
> ```
> # wpa_passphrase ESSID PSK > /etc/wpa_supplicant.conf
> ```
- The same thing, again! Why are we now generating a .conf file when the manual literally just said to manually edit it in the sentence before?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55503
