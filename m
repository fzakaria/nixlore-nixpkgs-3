From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia optimus: display-manager restarts on system upgrades
Date: Thu, 18 Jun 2020 18:29:47 +0000
Message-ID: <86123.c646234247@nixpkgs.nixlore.dev>
In-Reply-To: <86123@nixpkgs.nixlore.dev>
References: <86123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86123#issuecomment-646234247
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's wrong here? If you're trying to switch from an disabled/sync/offload to one or the other, it won't take effect unless Xorg is restarted (and there may be segfaults because some of the binaries won't be in `PATH`).

When I was using offload recently and sync (although longer back), testing new configurations with the same video card configuration had no problems.

An easy fix might just be not to restart `systemd-udev-trigger.service` when using `test` and `switch` like for `display-manager.service`. Though that might not be possible depending on what depends on the service.
