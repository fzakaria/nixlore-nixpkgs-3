From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Thu, 18 Mar 2021 10:20:01 +0000
Message-ID: <73095.c801802631@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-801802631
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm a similar issue with missing `/dev/dri/card0` on 20.09 with i3+xfce. It does not reproduce on master.

Workaround for 20.09:

```
  systemd.services.display-manager.after = [ "systemd-udev-settle.service" ];
```
