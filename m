From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Wed, 29 Jul 2020 10:41:42 +0000
Message-ID: <75800.c665589205@nixpkgs.nixlore.dev>
In-Reply-To: <75800@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#issuecomment-665589205
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92: Thank you this worked for me!
I was able to give this PR a try. Thanks for implementing this, it is super useful!

I tried configuring it like this:
```
wireless.iwd = {
  enable = true;
  networks = {
    "WLAN-936189".passphrase = "3603005128703121";
    "Domestic Hacking WG".passphrase = "12345678910";
  };
};
```
Which results in different files and it doesn't seem iwd is still able to autoconnect:
```
ls -la /var/lib/iwd
[...]
lrwxrwxrwx 1 root root   48 Jul 29 12:32 '=446f6d6573746963204861636b696e67205747.psk' -> /nix/store/yvwr68q7akzklsfai3qsb3x00hj5qqnn-ssid
lrwxrwxrwx 1 root root   48 Jul 29 12:36  WLAN-936189.psk -> /nix/store/kkmrqb20zaq8qw0h0mlxxy8cm9k8c2zk-ssid
```
The format inside the both profiles looks right but the essid name above looks strange. Unfortunately autoconnect does not work out of the box. I have to manually connect to the network again :(
Usually the profile would have a name like ``Domestic Hacking WG.psk`` and doesn't need the encoding.

Further I really would love to see 802.1x support, otherwise some networks would be missing in my configuration. In terms of security, I usually store sensitive variables, like passphrases or private keys encrypted in a seperate .nix-file.
