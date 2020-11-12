From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Thu, 12 Nov 2020 11:42:17 +0000
Message-ID: <67576.c726026842@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-726026842
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 I rebased it for now, will try to update when I have time to review the [commits](https://gitlab.gnome.org/GNOME/gimp/-/compare/e50f522d5bff841c9dcce32bffe3d52f62694dcd...master).

For now, it looks like they only [changed some languages from feature to boolean](https://gitlab.gnome.org/GNOME/gimp/-/commit/e77d9517f7d30aa1ab49bb8ecdc70a64858b2796) so we need to replace `never` with `false` here:

https://github.com/jtojnar/nixpkgs/blob/dc2786744e50290e290d591a75f6cc512cf31a1b/pkgs/applications/graphics/gimp/default.nix#L209

(same for JavaScript on Darwin).
