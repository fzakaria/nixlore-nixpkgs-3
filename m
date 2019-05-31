From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Fri, 31 May 2019 19:18:06 +0000
Message-ID: <9415.c497830127@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-497830127
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timjrd you won't be able to bundle `nixGL` because for now, nixGL must know the targeted driver at buildtime.

> They might use versions of libc, libstdc++, etc taken from nix. But that doesn't prevent versioning conflicts with nix apps that depend on other versions of libc, libstdc++, etc taken from nix too, correct?

That's why you MUST use nixgl with the same `nixpkgs` clone as the one used for your application. The `nixGL` derivation does have a `pkgs` attribute which *MUST* be set to the same `nixpkgs` clone as the one used by your application.
