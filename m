From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Fri, 20 Mar 2015 13:22:47 +0000
Message-ID: <6768.c84016619@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-84016619
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so to summarize, I see these options:
1. Add something like suid wrapper which will be suid'ed and will drop privileges and then execv required binary.
   
   pro
   - Relatively easy to add.
   
   con
   - Ugly - works only on NixOS, doesn't support multiple versions and other nix features.
   - Adds wrappers and unneeded potentially exploitable code for what is used to be very simple.
2. Copy binaries to suid path and set capabilities there.
   
   pro
   - Very easy to implement.
   
   con
   - Ugly - works only on NixOS, doesn't support multiple versions and other nix features.
   - Probably won't for in some cases where apps have additional directory structure requirements.
3. Add support for setting _Inheritable_ capabilities in nix store, NAR, etc. This should not affect security of nix-store. This will still need a wrapper, but it will be 
   
   con
   - Ugly - works only on NixOS, doesn't support multiple versions and other nix features.
   - Relativly difficult, requires some work in Nix and NixOS
4. Add support for setting extended attributes/setuid in nix store, NAR, etc. This will also require an access model, which will restrict unprivileged users from importing privileged packages in nixstore. This proposal is somewhat relative to https://github.com/NixOS/nix/pull/329 in terms of extending nixstore capabilities. 
   
   pro
   - cleanest solution - no ugly hacks like /var/setuid-wrappers, etc.
   - privileged apps will benefit from nix features(multiple versions, etc.)
   - privileged apps won't require nixos modules or/and nixos at all.
   - this will make possible to use PaX/Grsecurity features and improve security as requested in https://github.com/NixOS/nix/issues/185
   
   con
   - hard to implement
   - will require significant nixstore complication
   - requres @edolstra's blessing. And personally, I don't think such large thing could be merged with current type of management(no offense).
   - requires non-trivial policy management inside Nix (thanks @7c6f434c)

Personally, I prefer 4th solution as it is clean and nix-friendly. Also I think it was bad decision to leave this kind of stuff out of whitepaper.
