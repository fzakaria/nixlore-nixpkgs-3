From: "JamesAtIntegratnIO" <JamesAtIntegratnIO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty won't start - found no glX extensions
Date: Sun, 26 Jun 2022 03:25:03 +0000
Message-ID: <80702.c1166408691@nixpkgs.nixlore.dev>
In-Reply-To: <80702@nixpkgs.nixlore.dev>
References: <80702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80702#issuecomment-1166408691
X-GitHub-Login: JamesAtIntegratnIO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried with nixgl and couldn't solve it. Same problem, home-manager on Ubuntu. Could you detail how you solved it when you have a moment ? (I tried re-installing the gpu (nvidia) drivers and I've verifed that the driver works properly).

I just went through this, so here is how I solved it
[Add it to your inputs](https://github.com/JamesAtIntegratnIO/nix-dotfiles/blob/76f2ab4eaaeb45875c7f9b836331c33b93fa9e30/flake.nix#L6-L9)
[Add as an overlay](https://github.com/JamesAtIntegratnIO/nix-dotfiles/blob/76f2ab4eaaeb45875c7f9b836331c33b93fa9e30/flake.nix#L16-L24)
[Install it in packages](https://github.com/JamesAtIntegratnIO/nix-dotfiles/blob/76f2ab4eaaeb45875c7f9b836331c33b93fa9e30/packages.nix#L27)

After that it works with `nixGL alacritty`. I also updated the app menu in KDE so that it starts it that way as well.
Hope that helps.
