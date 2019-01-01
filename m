From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/startx: init
Date: Tue, 01 Jan 2019 19:50:54 +0000
Message-ID: <47773.c450752849@nixpkgs.nixlore.dev>
In-Reply-To: <47773@nixpkgs.nixlore.dev>
References: <47773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47773#issuecomment-450752849
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm not mistaken, one issue with this solution that xserver.dpi gets ignored?

Yes. You can pass X server options manually to startx:  `startx -- -dpi 100`. The global options are intentonally ignored to give each user control over how they want to run the X server. That's why I call it a dummy display manager.
