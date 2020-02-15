From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "No space left on device" running out of Inodes on server
Date: Sat, 15 Feb 2020 01:22:47 +0000
Message-ID: <79109.c586538545@nixpkgs.nixlore.dev>
In-Reply-To: <79109@nixpkgs.nixlore.dev>
References: <79109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79109#issuecomment-586538545
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this isn't NixOS specific issue. Ubuntu with unattended upgrades generates lots of extra kernel headers, which may deplete inodes. The solution is same: cleanup kernel headers after each upgrade.

So, if it's gonna to be documented, it should have reference from option `system.autoUpgrade.enable`.
