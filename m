From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: nautilus asks to install glib-networking to access HTTPS resources
Date: Sun, 21 Oct 2018 20:09:50 +0000
Message-ID: <48789.c431699881@nixpkgs.nixlore.dev>
In-Reply-To: <48789@nixpkgs.nixlore.dev>
References: <48789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48789#issuecomment-431699881
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try to run `nautilus -q; env $(nix-build -E 'with import <nixpkgs> {}; gnome3.nautilus.overrideAttrs (oldAttrs: { buildInputs = oldAttrs.buildInputs ++ [ glib-networking ]; })')/bin/nautilus` in your terminal?
