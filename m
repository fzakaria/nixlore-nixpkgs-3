From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The generated wpa_supplicant.conf should not be world-readable
Date: Thu, 14 May 2020 17:46:41 +0000
Message-ID: <87829.c628788845@nixpkgs.nixlore.dev>
In-Reply-To: <87829@nixpkgs.nixlore.dev>
References: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829#issuecomment-628788845
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is unfortunately a known issue and not avoidable as @emilazy explained very well.

Regarding the option documentation: I think it would be a good idea to document this a bit better:
- Add an additional warning to `networking.wireless.networks` (since there is already an example with `psk`)
- For `networking.wireless.networks.<name>.psk` mention that the file with the plaintext password is also world-readable.
- Add the warning also to `networking.wireless.networks.<name>.pskRaw` (the hashes are still a secret and IIRC also very insecure)

AFAIK a secure alternative is `networking.supplicant.<name>.configFile.path` (but make sure that the value is quoted to avoid copying the configuration file to the Nix store). Personally I use
```nix
system.activationScripts."wpa_supplicant" = ''
  ln -sfn /etc/nixos/wpa_supplicant.conf /etc/wpa_supplicant.conf
'';
```
but probably only for legacy reasons.

**Edit:** Example warning (only a quick suggestion based on the existing warning, feel free to change/improve it):
```
Be aware that the passwords/hashes will be written to the Nix store in plaintext and are world-readable as a result!
```
