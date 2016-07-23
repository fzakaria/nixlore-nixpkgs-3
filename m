From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Respect settings from ~/.pam_environment
Date: Sat, 23 Jul 2016 14:08:15 +0000
Message-ID: <8177.c234720108@nixpkgs.nixlore.dev>
In-Reply-To: <8177@nixpkgs.nixlore.dev>
References: <8177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8177#issuecomment-234720108
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dfoxfranke do you feel up to adjusting the profile script for this? https://github.com/NixOS/nixpkgs/blob/31c158ad453547993095b9425a60697738fdac5d/nixos/modules/programs/bash/bash.nix

Also, are you sure this is always a good idea? For example, if something in PAM sets an environment variable to some wrong default, then the NixOS version won't overwrite it.
