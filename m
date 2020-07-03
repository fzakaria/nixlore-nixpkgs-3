From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc crashes with qgnomeplatform enabled
Date: Fri, 03 Jul 2020 19:15:45 +0000
Message-ID: <87667.c653654896@nixpkgs.nixlore.dev>
In-Reply-To: <87667@nixpkgs.nixlore.dev>
References: <87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-653654896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily, we could add `wrapGAppsHook` and `gtk3` to vlc dependencies. But we will need to hardcode the schema path in https://gitlab.gnome.org/GNOME/gtk/-/blob/3.24.21/gtk/gtkfilechooserutils.c#L458 as described in https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues-unwrappable-package
