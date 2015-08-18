From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suspend does not trigger, despite desktopManagerHandlesLidAndPower = false
Date: Tue, 18 Aug 2015 16:32:26 +0000
Message-ID: <9313.c132267944@nixpkgs.nixlore.dev>
In-Reply-To: <9313@nixpkgs.nixlore.dev>
References: <9313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9313#issuecomment-132267944
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try:

```
  services.logind.extraConfig = ''
    HandleLidSwitchDocked=suspend
  '';
```
