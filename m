From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [steam] Steam Remote Play Together no longer works; libtier0_s.so missing
Date: Tue, 27 Apr 2021 06:57:24 +0000
Message-ID: <86257.c827363026@nixpkgs.nixlore.dev>
In-Reply-To: <86257@nixpkgs.nixlore.dev>
References: <86257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86257#issuecomment-827363026
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makes this work, but controller input does not seem to work on the remote client, unsure if that's related.

This should work if remote client has the correct udev rules installed. For Nixos, this is accomplished by doing `programs.steam.enable = true` or `environment.systemPackages = [ steam ];` or `services.udev.packages = [ steam ];`.

Edit:
```
$ ls /etc/udev/rules.d/ | grep steam
60-steam-input.rules
60-steam-vr.rules
```
