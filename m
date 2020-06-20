From: "mleonhard" <mleonhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ wifi does not work until the service is restarted
Date: Sat, 20 Jun 2020 00:00:25 +0000
Message-ID: <82462.c646902098@nixpkgs.nixlore.dev>
In-Reply-To: <82462@nixpkgs.nixlore.dev>
References: <82462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82462#issuecomment-646902098
X-GitHub-Login: mleonhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Raspberry Pi 4B was failing to load the wlan0 device.  The fix is to add `hardware.enableRedistributableFirmware = true;`.  The full working config is in https://github.com/Robertof/nixos-docker-sd-image-builder/issues/10#issuecomment-646901392

Shall we close this issue?
