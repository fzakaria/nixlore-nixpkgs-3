From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Fri, 21 Jun 2019 20:13:57 +0000
Message-ID: <31540.c504558764@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-504558764
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kraem
The is an activation script [here](https://github.com/NixOS/nixpkgs/blob/0b8efd8724e59964bad01060935ce291288761c9/nixos/modules/system/boot/timesyncd.nix#L43) which attempts to fix this. But its dependent on stateVersion, so maybe you have stateVersion not set, or set to something newer than 19.09?
