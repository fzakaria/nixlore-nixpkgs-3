From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice starts with warnings
Date: Fri, 11 May 2018 19:36:02 +0000
Message-ID: <39831.c388464967@nixpkgs.nixlore.dev>
In-Reply-To: <39831@nixpkgs.nixlore.dev>
References: <39831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39831#issuecomment-388464967
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It should output *which* locale is not supported and it should also output which ones *are* to make it easy to resolve the problem. 

Sorry, what you say should not be fixed in a wrapper. GTK does that, patching GTK error reporting is not in scope.

More to the point: do you have $LOCALE_ARCHIVE in your environment? It sounds like you use Nix on non-NixOS Linux, and do not use the default nix.sh profile snippet.

Unlike DBus and Java paths etc. where LibreOffice has some requirements and some other software doesn't, $LOCALE_ARCHIVE — to the best of my knowledge — is a universal thing for everything from Nixpkgs.
