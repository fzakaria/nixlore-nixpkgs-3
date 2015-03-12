From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 08:50:25 +0000
Message-ID: <6768.c78442634@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78442634
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For services there is serviceConfig.CapabilityBoundingSet and AppArmor has capability rules. If you only care about ad-hoc control of capabilities for specific executables, firejail has a capability filter feature, which I'm sure you could quite easily replicate in a custom setuid C wrapper. In the end, though, I think a rule-based MAC is the only solution which can address all your points (e.g., user/group capabilities).

I'm afraid I don't quite understand your points about writing stuff to the nix store, but I'm sure others will be able to comment on that.
