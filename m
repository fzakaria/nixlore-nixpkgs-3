From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add liquid rescale build option
Date: Fri, 25 Jun 2021 09:49:11 +0000
Message-ID: <83149.c868379320@nixpkgs.nixlore.dev>
In-Reply-To: <83149@nixpkgs.nixlore.dev>
References: <83149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83149#issuecomment-868379320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that if the substituteInPlace error shows up again for imagemagick 6, I can delete the substitute in place lines ([this](https://github.com/NixOS/nixpkgs/blob/3b392e8951cef55c2c56e8549107ccd0f1920f0d/pkgs/applications/graphics/ImageMagick/6.x.nix#L68) entire for-loop). I built the package with them deleted without a hitch, and it seems to run. I'm not sure why it's there in the first place, though so there may be unintended side effects. In either case that might be better as a separate PR.

I think those are only doing something when you are consuming imagemagick as a library. It would be better to remove that in a separate PR to get this PR faster merged.

Also when I look at the amount of rebuilds we need to target staging here.
