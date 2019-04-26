From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseeffects lacks icons
Date: Fri, 26 Apr 2019 13:46:26 +0000
Message-ID: <60253.c487062703@nixpkgs.nixlore.dev>
In-Reply-To: <60253@nixpkgs.nixlore.dev>
References: <60253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60253#issuecomment-487062703
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at pulseeffects wrapper, it doesn't have any icon themes (aside from hicolor which has none) in `XDG_DATA_DIRS`.

Because you aren't seeing any, I'm assuming you don't have an icon themes in your global environment for the application to use. You should probably just add `gnome3.adwaita-icon-theme` to `environment.systemPackages`.

See discussion at https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450060363
and #53857
