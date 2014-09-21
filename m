From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice has broken desktop files: "Exec=..." contains bad filepath
Date: Sun, 21 Sep 2014 21:09:04 +0000
Message-ID: <3463.c56312825@nixpkgs.nixlore.dev>
In-Reply-To: <3463@nixpkgs.nixlore.dev>
References: <3463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3463#issuecomment-56312825
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this could be fixed by replacing lines 180,181 in https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/libreoffice/default.nix
Original:
substituteInPlace "$f" --replace "Exec=libreoffice4.0" "Exec=$out/bin/soffice"
substituteInPlace "$f" --replace "Exec=libreoffice" "Exec=$out/bin/soffice"

To something like this:
execver = "${major}.${minor}"
substituteInPlace "$f" --replace "Exec=libreofficedev${execver}" "Exec=$out/bin/soffice"
substituteInPlace "$f" --replace "Exec=libreoffice${execver}" "Exec=$out/bin/soffice"
substituteInPlace "$f" --replace "Exec=libreoffice" "Exec=$out/bin/soffice"
