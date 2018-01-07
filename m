From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS is unable to boot when a disk fails to mount
Date: Sun, 07 Jan 2018 00:47:54 +0000
Message-ID: <32588.c355790238@nixpkgs.nixlore.dev>
In-Reply-To: <32588@nixpkgs.nixlore.dev>
References: <32588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32588#issuecomment-355790238
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reporting back, just in case anyone stubles across this - mine was actually a timeout issue. just added a `preDeviceCommands = "sleep 10"` and a `postDeviceCommands = "sleep 10"` and now i get one step further - seems like udev or kernel init is getting slower and/or sloppier gradually. 

For me this issue is now replaced by https://github.com/NixOS/nixpkgs/issues/26585 or something related... Thanks anyway
