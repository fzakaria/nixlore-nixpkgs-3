From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 17:52:41 +0000
Message-ID: <64384.c508943474@nixpkgs.nixlore.dev>
In-Reply-To: <64384@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384#issuecomment-508943474
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's new to me but it looks useful.   I tried it out with `mode = "chroot-only"` and the service seems to work fine but I get this log message:
```
Jul 06 10:17:52 sockeye systemd[24556]: Failed to create directory at /nix/store/0nqm27ihpwsd38mahblbrqxi92xy9lgm-zerotierone-chroot/usr: Read-only file system
```
This is issued before the pre-start script starts.
