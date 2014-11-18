From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xmonad: make a wrapper
Date: Tue, 18 Nov 2014 17:23:24 +0000
Message-ID: <5025.c63509070@nixpkgs.nixlore.dev>
In-Reply-To: <5025@nixpkgs.nixlore.dev>
References: <5025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5025#issuecomment-63509070
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We want proper environment set for `xmonad`  for additional Haskell libraries (configured by user) to be available in its configuration. Previously this was done by setting needed things in the session file that starts it (in NixOS configuration). That posed problems -- if one started `xmonad` from a shell, the environment was incorrect. This moves environment setting from xsession script into dedicated wrapper which can be placed into PATH, thus fixing particularly `xmonad --recompile` command (used to update xmonad according to the new config without restarting the session).

Sorry for my earlier brevity, I was in haste.
