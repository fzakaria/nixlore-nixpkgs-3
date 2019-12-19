From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Thu, 19 Dec 2019 04:28:48 +0000
Message-ID: <74893.c567327212@nixpkgs.nixlore.dev>
In-Reply-To: <74893@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#issuecomment-567327212
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you could give a hint about how this would be implemented, I'd be happy to give it a shot in #74894, then update this PR accordingly.

I see that the top of `top-level/python-packages.nix` has an `overrides` attr.  Should we hook in there?

One consideration though is that compute-optimized libraries are wider than just the python package set.  This `dnnl` library, for instance, has no python dependency, so it feels to me like we need the overlay at the top-level, not the python level (as in `pkgsMusl` or `pkgsStatic`).
