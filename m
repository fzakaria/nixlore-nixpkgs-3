From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE / KOrganizer Dependencies Missing
Date: Sun, 27 May 2018 22:40:12 +0000
Message-ID: <38887.c392382242@nixpkgs.nixlore.dev>
In-Reply-To: <38887@nixpkgs.nixlore.dev>
References: <38887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38887#issuecomment-392382242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a long debugging session I found out that `kdeApplications.akonadi-mime` was missing.
In my case it was not only required to install it into my own profile (`~/.nix-profile`) but also in `environment.systemPackages` since it looked into `/run/current-system/sw/share/mime/types` before it checks the other directory.
