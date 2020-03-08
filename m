From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade path from 19.09 to 20.03 broken
Date: Sun, 08 Mar 2020 16:27:25 +0000
Message-ID: <82056.c596223767@nixpkgs.nixlore.dev>
In-Reply-To: <82056@nixpkgs.nixlore.dev>
References: <82056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82056#issuecomment-596223767
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get around this issue I made an override with Nextcloud 17.0.3 and then used `nextcloud-occ upgrade`. Then I removed that override and made the final upgrade to Nextcloud 18.
The override in my configuration:
```
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    nextcloud = super.nextcloud.overrideAttrs (oldAttrs: rec {version = "17.0.3"; src = pkgs.fetchurl { url = "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2"; sha256 = "0i3lwk86xcz2qmqjjw69r6k706ygsfw8b9bxl0q2kps7iy4527ch"; }; });
  };
```
As I also executed a lot of other commands that lead to various errors I'm not sure that those two upgrade steps I mentioned are enough, but I really don't feel like restoring from backup to the old version and trying the upgrade again.
