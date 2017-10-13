From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary: update to 0.11.4 or to 0.12
Date: Fri, 13 Oct 2017 17:00:38 +0000
Message-ID: <30024.c336509796@nixpkgs.nixlore.dev>
In-Reply-To: <30024@nixpkgs.nixlore.dev>
References: <30024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30024#issuecomment-336509796
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix-store --query --tree /nix/store/*geary-0.12.0` shows gtk2 as a transitive dependency from webkitgtk (which depends on both GTK 2 and GTK 3) and gnome-themes-standard. I do not think the latter is necessary for GTK 3 applications since Adwaita is built into GTK 3.
