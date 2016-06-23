From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 16:52:39 +0000
Message-ID: <16356.c228112542@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-228112542
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XDG autostart won't work when you're sshing into a server without a desktop environment. (Anyway in the long term I imagine `gnome-session`, etc will be replaced by the systemd user service manager.) An option could be added, but from the user's perspective that would be redundant. If the systemd user service works well enough, it doesn't matter how the emacs daemon is started.

@michalrus, I checked your dotfiles. Which environment variables would you need in emacs which aren't better set through `environment.variables`?
