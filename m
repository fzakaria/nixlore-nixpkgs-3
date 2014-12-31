From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Segmentation fault when open a file dialog
Date: Wed, 31 Dec 2014 09:07:13 +0000
Message-ID: <5508.c68431149@nixpkgs.nixlore.dev>
In-Reply-To: <5508@nixpkgs.nixlore.dev>
References: <5508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5508#issuecomment-68431149
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, fixed. The affected user had some older kdelibs and kde-runtime packages installed. I removed them.

`/home/user/.nix-profile/lib/kde4/plugins/` is empty and VB's file dialogs are working. I guess the recently kde upgrade from 4.14.1 to 4.14.3 has caused the conflicts. `/var/run/current-system/sw` had 4.14.3 and the user profile 4.14.1.

Sorry for that user error.
