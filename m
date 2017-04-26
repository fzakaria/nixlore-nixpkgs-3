From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx-engines.mozc: 2.17.2313.102.1 -> 2.18.2612.102.1 and other minor fcitx packages updates
Date: Wed, 26 Apr 2017 11:47:21 +0000
Message-ID: <25237.c297375305@nixpkgs.nixlore.dev>
In-Reply-To: <25237@nixpkgs.nixlore.dev>
References: <25237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25237#issuecomment-297375305
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's puzzling, does the error also happens with other GTK 2 applications, eg geany?

Could you try the configuration in a clean VM to see if it still happens?
For example you can use the configuration http://nixpaste.nixos.tech-meetups.tokyo/eJX3WYR7 and build a VM with the following command:

```sh
$ nixos-rebuild build-vm -I nixpkgs=/path/to/nixpkgs -I nixos-config=/path/to/configuration/file.nix
```

Also, mozc is somehow touchy with its main server, if you did an update and haven't rebooted afterwards, you can try to reboot that sometimes fix strange state problems.
