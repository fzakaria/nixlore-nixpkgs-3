From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option for generators.toINI to preserve order
Date: Thu, 02 Apr 2020 04:52:01 +0000
Message-ID: <81986.c607619635@nixpkgs.nixlore.dev>
In-Reply-To: <81986@nixpkgs.nixlore.dev>
References: <81986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81986#issuecomment-607619635
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not possible as Nix doesn't maintain the order of attribute sets internally (and it would be very weird if it did, as `{ a = 0; b = 1; }` wouldn't be the same as `{ b = 1; a = 0; }` anymore).

@aanderse I guess you meant to link to https://github.com/NixOS/nixpkgs/issues/82205, which has since been implemented :)
