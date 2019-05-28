From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Tue, 28 May 2019 13:40:25 +0000
Message-ID: <59985.c496520891@nixpkgs.nixlore.dev>
In-Reply-To: <59985@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#issuecomment-496520891
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you haven't enabled anything with a declarative option

I didn't change anything in the syncthing config. This happened after a `nixos-rebuild switch --upgrade` and then reboot.

Thanks for the workaround, I'll have to try it out. Or, perhaps even better, just move to this (awesome) new declarative config.

EDIT: Not sure if it's relevant, but here's the syncthing config I had been using:

```
  services.syncthing = {
    enable = true;
    user = "alex";
    openDefaultPorts = true;
    dataDir = "/home/alex/.config/syncthing";
  };
```
