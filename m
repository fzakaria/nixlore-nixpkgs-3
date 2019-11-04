From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Plasma5: Use upstream xsession/wayland-session files
Date: Mon, 04 Nov 2019 17:41:57 +0000
Message-ID: <56988.c549466659@nixpkgs.nixlore.dev>
In-Reply-To: <56988@nixpkgs.nixlore.dev>
References: <56988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-549466659
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this now ready for prime time?

See https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-477703129.

To paraphrase:
1. ~Autologin is still broken in sddm if you use upstream sessions.~
~Needs https://github.com/NixOS/nixpkgs/pull/53843 or similar idea from @hedning~
2. there's no integration testing for plasma wayland
3. Something is improperly wrapped or missing a wrapper
https://github.com/NixOS/nixpkgs/pull/56988#issuecomment-539064285

Also, since the session names have changed, what will happen for users that have done
```
services.xserver.desktopManager.default = "plasma5";
```
for the xsession?
