From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] display-manager: systemd-udev-settle serves no purpose, boot 10% faster
Date: Sun, 07 May 2017 03:25:13 +0000
Message-ID: <25311.c299679889@nixpkgs.nixlore.dev>
In-Reply-To: <25311@nixpkgs.nixlore.dev>
References: <25311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25311#issuecomment-299679889
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that technically the display manager is prone to a race condition but in the vast majority of cases, udev manages to create the device node in time. There is a similar bug on ubuntu but regarding lightdm: https://bugs.launchpad.net/ubuntu/+source/lightdm/+bug/969489

We cannot simply do ```wants = [ "dev-dri-card0.device" ];``` as we need udev to tag the device nodes in order to show up as "wantable" for systemd.

In my opinion, we should merge this and then start looking at the udev tagging in case we see odd test failures again - remember that kde5, sddm and xfce tests are passing with this change.
