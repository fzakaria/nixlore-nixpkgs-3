From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl fails to find x11 keyboard definitions
Date: Sun, 17 Mar 2019 14:02:54 +0000
Message-ID: <19629.c473668743@nixpkgs.nixlore.dev>
In-Reply-To: <19629@nixpkgs.nixlore.dev>
References: <19629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19629#issuecomment-473668743
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that an installed-by-default utility (localectl) should be broken unless a non-default option value is specified in configuration.nix.

I think the problem in this case is localectl. The option (`services.xserver.exportConfiguration`) is fine. If we're patching it anyway, shouldn't it be patched be to look in the nix store?
