From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install NixOS on btrfs encrypted root
Date: Sat, 28 May 2016 19:07:28 +0000
Message-ID: <15786.c222324709@nixpkgs.nixlore.dev>
In-Reply-To: <15786@nixpkgs.nixlore.dev>
References: <15786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15786#issuecomment-222324709
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz that's true ... but the key only serves to prevent someone with physical access from booting the device; an attack involving both gaining physical access and owning a service to leak the key would be quite elaborate. I'm mainly concerned about protecting data in case of theft, though, if you're being targeted by a motivated attacker/government agency, storing the LUKS key for the rootfs in the Store is probably a bad idea.
