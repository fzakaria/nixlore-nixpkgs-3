From: "jheidbrink" <jheidbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How can I fix a corrupt manifest.nix?
Date: Fri, 03 May 2024 09:14:06 +0000
Message-ID: <18279.c2092616621@nixpkgs.nixlore.dev>
In-Reply-To: <18279@nixpkgs.nixlore.dev>
References: <18279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18279#issuecomment-2092616621
X-GitHub-Login: jheidbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered a corrupt `manifest.nix` for my two users. I don't use `nix profile` myself, the profiles were created by home-manager. Given that I include home-manager in my configuration.nix, the broken manifest.json also broke `nixos-rebuild switch`. In order to fix it, I removed `/nix/var/nix/profiles/per-user/<user>/{profile,profile-xyz-link}` and created a new symlink to `profile-abc-link` where `abc = xyz - 1`. Works so far :crossed_fingers:
