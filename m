From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 05:31:11 +0000
Message-ID: <7370.c97311103@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97311103
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It already does only happen once! When it reconfigures itself from userdata, it removes the reconfiguration script from the current configuration (unless you explicitly add it back, of course).

@copumpkin Ah, that makes sense - you could just overwrite the `amazon-init.nix`, of course :).

I see where you're copying over the `configuration.nix`, but I don't see where you're copying over the `amazon-init.nix` (which the former refers to), so I'm not really sure how this branch works, unless I'm missing something.

Here's what I have: https://github.com/NixOS/nixpkgs/compare/master...cstrahan:nixos-userdata
