From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module-backed config file generation exposed beyond NixOS
Date: Fri, 01 Jan 2027 15:08:48 +0000
Message-ID: <564656.c8283959424@nixpkgs.nixlore.dev>
In-Reply-To: <564656@nixpkgs.nixlore.dev>
References: <564656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564656#issuecomment-8283959424
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101150848.YkQBngnsDMiG4_YEI86y79i86LVAfEulKoEQp42-CO8@z>

> Sounds like [`home.file`](https://nix-community.github.io/home-manager/usage/dotfiles.html#advanced-file-behavior) from home-manager, no?

I have been thinking for some time that we actually need something like this—or perhaps a seamless bridge—that would allow Home Manager to be plugged into NixOS, much like a library or a module. As it stands, these two systems are better understood as distinct distributions whose layers happen to overlap. On a standard NixOS installation with a single user, Home Manager doesn't make much sense to me, since everything it addresses can be handled directly via NixOS itself or through Flakes. Furthermore, at a fundamental level, the lack of portability within the NixOS ecosystem has led to significant duplication of implementation. For instance, what is the actual difference between `programs.<name>` and `services.<name>`—take Sway, for example? Does Sway don't require a service to be properly integrated as a compositor? According to the current [implementation](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/wayland/sway.nix), it does need a Service. But what does that imply about these two interfaces? There is no clear distinction here.
