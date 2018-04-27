From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect still broken in virt-viewer
Date: Fri, 27 Apr 2018 09:01:04 +0000
Message-ID: <39596.c384910764@nixpkgs.nixlore.dev>
In-Reply-To: <39596@nixpkgs.nixlore.dev>
References: <39596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39596#issuecomment-384910764
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the polkit rule is not installed. It should work if you explicitly add  `spice-gtk` to your `environment.systemPackages`. I know this needs better documentation and should become a nixos module eventually so you can just enable everything in a single setting.
