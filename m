From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Tue, 29 Sep 2020 21:04:24 +0000
Message-ID: <80038.c700985950@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-700985950
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar 

`systemctl --user show -p UnitPath --value` lists `/home/aidenn/.nix-profile/share/systemd/user` under search paths; but that directory doesn't exist in my profile?  I suspect something is confused between the user profile systemd configuration and packages that install user services.  In 20.03 gnome3.evolution worked, but in 20.09 it required me to make a symlink as you suggested for it to work properly; not sure if something changed in systemd, evolution, or nixpkgs in that time period.
