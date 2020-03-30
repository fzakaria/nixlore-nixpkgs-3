From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: switch-to-configuration script does not correctly add a boot entry when executed standalone
Date: Mon, 30 Mar 2020 21:36:35 +0000
Message-ID: <82851.c606264627@nixpkgs.nixlore.dev>
In-Reply-To: <82851@nixpkgs.nixlore.dev>
References: <82851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82851#issuecomment-606264627
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth I also stumbled into this. I see both nixops and morph calling `nix-env -p /nix/var/nix/profiles/system --set ./result`, but I don't see a reason why it can't be part of `switch-to-configuration` (it should IMHO).
