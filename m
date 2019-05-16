From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: xserver.displayManager: use slim for automatic logins
Date: Thu, 16 May 2019 03:21:32 +0000
Message-ID: <46396.c492901472@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396#issuecomment-492901472
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR also fixes another bug: if the desktop manager crashes, it causes lightdm to restart but it won't auto-login again, therefore getting stuck at the 'enter password' screen.
I was observing this behavior with Kodi, but when I tried applying this PR to my config, the bug is fixed.
