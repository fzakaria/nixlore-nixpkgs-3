From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: format bool params to on/off
Date: Wed, 25 Mar 2020 17:18:43 +0000
Message-ID: <80807.c603972165@nixpkgs.nixlore.dev>
In-Reply-To: <80807@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807#issuecomment-603972165
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let’s keep it simple and pass these as attributes like `mkValueString` here [...]

@Profpatsch Hm, I am probably missing something, but to me it looks like `mkKeyValueDefault` in snippet that you've linked to behaves the same way `toGNUCommandLine` does here:

https://github.com/NixOS/nixpkgs/blob/1d92613af6632627a2e2dd1cc09885027909f7e5/lib/cli.nix#L86-L90

Which would imply the same issue @Gabriel439 described above.
