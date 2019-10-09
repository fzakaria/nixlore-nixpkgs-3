From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl lock-session isn't working as services.xserver.xautolock.locker
Date: Wed, 09 Oct 2019 22:07:32 +0000
Message-ID: <67350.c540223981@nixpkgs.nixlore.dev>
In-Reply-To: <67350@nixpkgs.nixlore.dev>
References: <67350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67350#issuecomment-540223981
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
services.xserver.displayManager.sessionCommands = pkgs.lib.mkAfter ''
  ${pkgs.xss-lock}/bin/xss-lock -- ${pkgs.slim}/bin/slimlock &
  ${pkgs.xorg.xset}/bin/xset s 300
'';
```
This did the trick.
