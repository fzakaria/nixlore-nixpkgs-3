From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Thu, 02 Dec 2021 20:41:48 +0000
Message-ID: <76108.c984985110@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-984985110
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself to the vboxusers group fixed the issue for me.

`virtualisation.virtualbox.host.enable` says 
 
> In order to pass USB devices from the host to the guests, the user needs to be in the vboxusers group.

I didn't touch the USB configurations but I still had to be in the group. Maybe that helps?
