From: "WildCryptoFox" <WildCryptoFox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpa_supplicant.conf incorrect handling of AES keys
Date: Tue, 09 Feb 2016 15:10:15 +0000
Message-ID: <12892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12892
X-GitHub-Login: WildCryptoFox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wpa_supplicant` has two forms of input for the `psk` field. `psk="passphrase"` and `psk=AES_KEY`. I personally use the latter as it is the output of `wpa_passphrase` and better than having cleartext passphrases. (This also works with a random AES key - so long that it is shared)

```
networking.wireless.networks.ssid.psk="AES_KEY";
```

The current implementation lacks the distinction and only works with passphrases. I believe this should be `aes-psk="AES-KEY"`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12892
