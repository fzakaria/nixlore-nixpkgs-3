From: "Sophia-Gold" <Sophia-Gold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Sat, 23 Sep 2017 04:55:36 +0000
Message-ID: <29290.c331610772@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331610772
X-GitHub-Login: Sophia-Gold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for clearing up how kernel updates work, even though we've ruled that out as the cause.

And wow, I must have written this before coffee to have linked to Nix, the neuroscience information exchange format :rofl: At least I know my Nix version is up to date...

I agree it really does seem like a gnome issue, specifically with GDBus, and whatever extensions are causing trouble are just still present when I launch into xterm. I'm at loss, though. I know you can specify gnome packages with `services.dbus.packages = with pkgs`, but most users don't seem to need to. 

Fwiw, the issue I linked to above about PackageKit says it's totally unnecessary with Nix and links to another issue with how to fix it until 1.12 hits stable, although it seems to make more sense to just disable it...if `services.packagekit.enable = pkgs.lib.mkForce false` does in fact do that.
