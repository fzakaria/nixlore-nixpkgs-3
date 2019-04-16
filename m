From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update libimobiledevice packages, fix usbmuxd
Date: Tue, 16 Apr 2019 23:57:39 +0000
Message-ID: <59734.c483885690@nixpkgs.nixlore.dev>
In-Reply-To: <59734@nixpkgs.nixlore.dev>
References: <59734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59734#issuecomment-483885690
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait no, I *did* bisect it, and it lead me to https://github.com/nixos/nixpkgs/commit/4bf34f16d8f4e703d4975f854d7c69378123cd8f from #54953

I've been testing `usbmuxd` with just
```
$ nix-build -A usbmuxd
$ sudo result/bin/usbmuxd -U usbmux -f
```

and an iOS device plugged in. In https://github.com/NixOS/nixpkgs/commit/4bf34f16d8f4e703d4975f854d7c69378123cd8f this leads to an immediate failure:

```
[01:53:26.446][3] usbmuxd v1.1.1 starting up
[01:53:26.447][3] Successfully dropped privileges to 'usbmux'
[01:53:26.456][3] Initialization complete
[01:53:26.457][3] Connecting to new device on location 0x3000b as ID 1
[01:53:26.457][3] Connected to v2.0 device 1 on location 0x3000b with serial number 073e1cde3e4009384fc8455c6f95a96456ebf6b0
[01:53:26.458][2] Attempted to connect to nonexistent device 0
[01:53:26.458][1] preflight_worker_handle_device_add: ERROR: Could not connect to lockdownd on device 073e1cde3e4009384fc8455c6f95a96456ebf6b0, lockdown error -8
```

But on 0faa6bab501 (master before the merge):

```
[01:54:14.138][3] usbmuxd v1.1.1 starting up
[01:54:14.139][3] Successfully dropped privileges to 'usbmux'
[01:54:14.149][3] Initialization complete
[01:54:14.150][3] Connecting to new device on location 0x3000b as ID 1
[01:54:14.150][3] Connected to v2.0 device 1 on location 0x3000b with serial number 073e1cde3e4009384fc8455c6f95a96456ebf6b0
```

So it might be that you just didn't check for this error or just didn't test this usecase. Or it might be that something in your stack is different, I'm running a pretty old iOS version, maybe the error regarding `lockdownd` would only occur in older versions.
