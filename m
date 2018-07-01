From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Sun, 01 Jul 2018 15:29:49 +0000
Message-ID: <19590.c401613905@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-401613905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try `XDG_DATA_DIRS="$(nix-build -A gnome3.mutter)/share:$XDG_DATA_DIRS" gnome-control-center keyboard`. The error you are seeing is caused by missing GNOME shell SCHEMAS, which will most likely be in the current variable.
