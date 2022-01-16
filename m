From: "bmwalters" <bmwalters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] carthage: init at 0.34.0
Date: Sun, 16 Jan 2022 03:48:07 +0000
Message-ID: <87199.c1013804948@nixpkgs.nixlore.dev>
In-Reply-To: <87199@nixpkgs.nixlore.dev>
References: <87199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87199#issuecomment-1013804948
X-GitHub-Login: bmwalters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my shot at packaging carthage using code from https://euandreh.xyz/swift2nix.git:

https://github.com/bmwalters/nixpkgs/tree/carthage/pkgs/development/mobile/carthage/default.nix

It avoids hardcoding dependencies while still fetching them through nix. It has several unsolved problems before it's ready for nixpkgs though. For example it may be cleaner to rely on editing Package.swift to point to local checkouts of dependencies as you've done here and as is done in this other swift2nix: https://github.com/zachcoyle/swift2nix.
