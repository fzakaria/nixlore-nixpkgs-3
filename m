From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.enable = true is underspecified
Date: Tue, 23 Jun 2026 17:25:17 +0000
Message-ID: <22734.c4781759054@nixpkgs.nixlore.dev>
In-Reply-To: <22734@nixpkgs.nixlore.dev>
References: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734#issuecomment-4781759054
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original concerns have largely been addressed. The vague wording quoted here no longer exists — enable and install now document the emacsclient workflow and the manual systemctl --user start emacs path. The sddm-running-a-daemon symptom is also mitigated by services.emacs.startWithGraphical (default services.xserver.enable), which hooks graphical-session.target instead of default.target, so greeter/service accounts no longer pick up the daemon in the common graphical setup.

Per-user enablement (the all-or-nothing point raised in the thread) is now better handled by Home Manager's services.emacs. Closing as resolved — please reopen if the underspecification still bites.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
