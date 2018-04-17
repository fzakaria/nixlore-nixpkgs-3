From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 11:01:33 +0000
Message-ID: <39057.c381949239@nixpkgs.nixlore.dev>
In-Reply-To: <39057@nixpkgs.nixlore.dev>
References: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057#issuecomment-381949239
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think so, `hicolor-icon-theme` does not really contain any icons. The fallback icons (`adwaita-icon-theme` a.k.a. `gnome3.defaultIconTheme`) are usually added by each package that needs them with a help from `wrapGAppsHook`.

I am starting to doubt that should be done – it just adds an unnecessary package to the closure when user chooses a different icon theme. It would be really nice to make packages depend on an interface (e.g. ABI for libraries or directory subtree for icons) and you could swap the dependencies without recompiling the package (something like fixed-output derivations but more general). **Edit:** something like https://github.com/NixOS/nix/issues/1080
