From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `who` and `w` doesn't show the X session and X consoles when using slim or SDDM for DM
Date: Thu, 23 Mar 2017 23:56:50 +0000
Message-ID: <19220.c288895490@nixpkgs.nixlore.dev>
In-Reply-To: <19220@nixpkgs.nixlore.dev>
References: <19220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19220#issuecomment-288895490
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 did you find a way to enable it on slim?
It works for me with:
```
displayManager.slim.extraConfig = ''
  sessionstart_cmd    ${pkgs.xorg.sessreg}/bin/sessreg -a -l tty7 %user
  sessionstop_cmd     ${pkgs.xorg.sessreg}/bin/sessreg -d -l tty7 %user
'';
```

Maybe we should make it default in slim module?
