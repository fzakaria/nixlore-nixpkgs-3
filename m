From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/generate-config: Don't generate swap devices
Date: Tue, 02 Dec 2014 22:22:19 +0000
Message-ID: <5202.c65316523@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202#issuecomment-65316523
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think if you want to guarantee that swap devices exist at boot we should leave the option. This way if systemd never finds the swap it is obvious to the user and they don't find out it is broken when they go to hibernate their system or something.
