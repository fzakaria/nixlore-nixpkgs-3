From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem Installing GHC on Raspberry Pi 3
Date: Thu, 16 Nov 2017 03:08:10 +0000
Message-ID: <31666.c344801888@nixpkgs.nixlore.dev>
In-Reply-To: <31666@nixpkgs.nixlore.dev>
References: <31666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31666#issuecomment-344801888
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like there is already a PR on this https://github.com/NixOS/nixpkgs/pull/29688, and it also includes bootstrapping for aarch64. 

@dhess, I tried your Gist, and it seems to work. You have to put the 8.0.2.nix and 8.0.1-binary.nix in another folder, as putting them directly in the overlays folder makes nix load them. This results in weird errors. I am currently confirming that all works by compiling everything, but it takes some time.
