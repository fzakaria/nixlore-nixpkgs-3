From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Wed, 11 Jan 2023 05:33:03 +0000
Message-ID: <32556.c1378261367@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-1378261367
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, this is my config to suppress boot messages on my machines:

```
  boot = {
    kernelParams = [ "quiet" "splash" ];
    plymouth.enable = true;
    consoleLogLevel = 0;
    initrd.verbose = false;
  };
```
