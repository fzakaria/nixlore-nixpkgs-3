From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to start
Date: Sat, 06 Jun 2015 19:38:48 +0000
Message-ID: <8143.c109642801@nixpkgs.nixlore.dev>
In-Reply-To: <8143@nixpkgs.nixlore.dev>
References: <8143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8143#issuecomment-109642801
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar That's a good point. In that case, I think `nixos-rebuild` should just fail if the permissions are incorrect. We should also check that the user can `cd` into `$HOME` (provided it exists, of course). In this case, I think the problem was probably my earlier attempts at playing around with SDDM left that directory around with the wrong permissions.
