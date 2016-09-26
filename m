From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop suspends again incorrectly after opening the lid
Date: Mon, 26 Sep 2016 16:28:08 +0000
Message-ID: <18981.c249621750@nixpkgs.nixlore.dev>
In-Reply-To: <18981@nixpkgs.nixlore.dev>
References: <18981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18981#issuecomment-249621750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you get the same behavior, 
if you set your power key to suspend.

```
# /etc/nixos/configuration.nix
services.logind.extraConfig = "
  HandleLidSwitch=ignore
  HandlePowerKey=suspend
";
```

There was also a udev command, which shows events like lid close, but I cannot remember...
Maybe lid open does also send a lid close event or something like that? 
Or the lid close event gets triggered a second time after wakeup.
