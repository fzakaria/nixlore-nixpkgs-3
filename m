From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The generated wpa_supplicant.conf should not be world-readable
Date: Mon, 16 Aug 2021 14:30:34 +0000
Message-ID: <87829.c899558839@nixpkgs.nixlore.dev>
In-Reply-To: <87829@nixpkgs.nixlore.dev>
References: <87829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87829#issuecomment-899558839
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a way to have a declarative `networking.wireless` while keeping the secrets safe: the environment method.
Basically you:
1. put your secrets, PSKs in this case, as shell-like variable definitions inside in a well-protected file, like:
```
HOME_PSK=0a2f8bb1ee2f42d9958d35bc8b5a8771
WORK1_PSK=8fb93b9b7dbec0805a9f0d252a5f8b40
```
2. give this file to systemd via `EnvironmentFile=` so it's loaded into the environment of `wpa_supplicant`
3. configure NixOS using the variable names, instead of the actual secrets:
```nix
{
  networking.wireless.networks = {
    home.pskRaw = "@HOME_PSK@";
    work1.pskRaw = "@WORK1_PSK@";
  };
}
```
4. copy wpa_supplicant.conf to a private directory like /var/lib/wpa_supplicant and substitute the variables using envsubst/sed
5. run wpa_supplicant with this file

I think this works fine for `pskRaw`, but we'll likely run into escaping issues for the plaintext `psk`. I'm not sure how to deal with this.
