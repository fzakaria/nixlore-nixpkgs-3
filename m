From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromiumWrapper : Flash not found, garbage collected?
Date: Wed, 24 Dec 2014 14:29:16 +0000
Message-ID: <5355.c68055283@nixpkgs.nixlore.dev>
In-Reply-To: <5355@nixpkgs.nixlore.dev>
References: <5355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5355#issuecomment-68055283
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just experienced this too ("Shockwave Flash has crashed", because chromium referred to non-existing store path). I had done "sudo nix-channel --update" (on release-14.12 branch) and then "sudo nixos-rebuild switch". But I probably also did a garbage collect... not sure.

After doing another "sudo nixos-rebuild switch", a new chromium package was downloaded and the issue dissappeared. I'm a bit confused as to what _exactly_ happened, and in which order, but at least the issue fixed itself with "nixos-rebuild switch".
