From: "lukasstevens" <lukasstevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kwallet doesn't unlock on login
Date: Sat, 25 Apr 2020 14:31:49 +0000
Message-ID: <69632.c619388330@nixpkgs.nixlore.dev>
In-Reply-To: <69632@nixpkgs.nixlore.dev>
References: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632#issuecomment-619388330
X-GitHub-Login: lukasstevens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue with the following setup:
- `security.pam.services.lightdm.enableKwallet = true;`
- `kwallet-pam` and `kdeFrameworks.kwallet` in `environment.systemPackages`
- `home-manager` manages the xsession which means that it generates a `.xsession` file that starts the window manager (i3 in my case)
- putting `${pkgs.kwallet-pam}/libexec/pam_kwallet_init` into `.xsession` via `home-manager`
- checking that `/run/current-system/sw/etc/xdg/autostart/pam_kwallet_init.desktop` is present

The result is that in NixOS 20.03 `kwalletd` does not start at all and there is no entry in the `coredumpctl` log either. I can, however,  unlock the wallet manually with `kwalletmanager`.
With NixOS 19.09 `kwalletd` did start automatically but was not unlocked automatically despite naming it kdewallet and it having the same password as my user.

Any further ideas on what I could try to alleviate this issue?
