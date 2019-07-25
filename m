From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 user session is not initialized correctly using lightdm
Date: Thu, 25 Jul 2019 03:56:14 +0000
Message-ID: <62639.c514885547@nixpkgs.nixlore.dev>
In-Reply-To: <62639@nixpkgs.nixlore.dev>
References: <62639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62639#issuecomment-514885547
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's our PAM settings that are wrong:

```sh
$ grep systemd /etc/pam.d/{lightdm,sddm}
/etc/pam.d/sddm:session optional /nix/store/wzrglgf7i2zajmm5k53hypgnv3n0z3v6-systemd-242/lib/security/pam_systemd.so
```

We need to load pam_systemd.so for lightdm in order for the proper session variables to be set.
