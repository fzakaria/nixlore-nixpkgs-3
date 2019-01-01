From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Tue, 01 Jan 2019 20:21:15 +0000
Message-ID: <53111.c450754456@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-450754456
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean that if you `cp /run/current-system/sw/share/applications/org.gnome.Weather.Application.desktop ~/.local/share/applications` and restart GNOME Shell, it will not appear in the menu but after you change the `Icon` to an existing absolute path it will appear?

You could try to find the icon `bash -c 'IFS=:; for d in $XDG_DATA_DIRS; do find "$d" -name org.gnome.Weather.png; done'`.
