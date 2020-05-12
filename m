From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird U2F support doesn't work
Date: Tue, 12 May 2020 20:06:17 +0000
Message-ID: <87642.c627564955@nixpkgs.nixlore.dev>
In-Reply-To: <87642@nixpkgs.nixlore.dev>
References: <87642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87642#issuecomment-627564955
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I had actually been using the following code manually, since my use of U2F goes back to before the `hardware.u2f.enable` option existed.

```
  services.udev.packages = with pkgs; [
    libu2f-host
  ];
    
  environment.systemPackages = with pkgs; [
    libu2f-host
  ];
```

Looking at the implementation of `hardware.u2f.enable`, this looks more than sufficient (I probably didn't need to add it to `systemPackages`).

I have now re-tested with `hardware.u2f.enable = true`. I get the same behavior as in my original report.
