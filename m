From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flatpak: add flatpak's XDG_DATA_DIRS to the environment
Date: Tue, 22 May 2018 00:31:07 +0000
Message-ID: <40881.c390825783@nixpkgs.nixlore.dev>
In-Reply-To: <40881@nixpkgs.nixlore.dev>
References: <40881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40881#issuecomment-390825783
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does that look good? I left `XDG_DESKTOP_PORTAL_PATH` as a variable, not sure if it made sense to do
```
environment.profileRelativeEnvVars = {
  XDG_DESKTOP_PORTAL_PATH = [ "/share/xdg-desktop-portal/portals" ];
};
