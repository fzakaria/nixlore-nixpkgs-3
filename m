From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: akonadi doesn't start
Date: Mon, 20 Jul 2015 09:45:23 +0000
Message-ID: <8900.c122827818@nixpkgs.nixlore.dev>
In-Reply-To: <8900@nixpkgs.nixlore.dev>
References: <8900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8900#issuecomment-122827818
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you need my changes in #8494

On Mon, Jul 20, 2015 at 1:59 AM sjau notifications@github.com wrote:

> Hi there
> 
> I'm trying to run KMail/Kontact on KDE4 but Akonadi just seems to refuse
> to run. I have - among others -those packages installed:
> 
> ```
> kde4.akonadi
> kde4.applications
> kde4.kdeadmin
> kde4.kdeaccessibility
> kde4.kdebase_workspace
> kde4.kdebindings
> kde4.kdegames
> kde4.kdegraphics
> kde4.kdelibs
> kde4.kdenetwork
> kde4.kdepim
> kde4.kdepim_runtime
> kde4.kdepimlibs
> kde4.kdesdk
> kde4.kdevelop
> kde4.kdevplatform
> kde4.kdewebdev
> kde4.kde_baseapps
> kde4.kde_base_artwork
> kde4.kde_wallpapers
> kde4.konversation
> kde4.kdemultimedia
> kde4.kdeplasma_addons
> kde4.networkmanagement
> kde4.oxygen_icons
> kde4.kdeutils
> ```
> 
> When I just run akonadictl start from the cli I get this output:
> https://paste.debian.net/284072/
> 
> From what I see on lines 51-57 there's seems to be an issue with MariaDB.
> 
> As regard to MySQL/MariaDB I have in my configuration.nix:
> 
> # Enable mysql
> 
> services.mysql = {
>     enable = true;
>     dataDir = "/var/mysql";
>     user = "mysql";
>     package = pkgs.mysql;
> };
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/8900.
