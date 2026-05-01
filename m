From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell breaks if bash is in scope
Date: Fri, 01 May 2026 01:27:59 +0000
Message-ID: <29960.c4357280409@nixpkgs.nixlore.dev>
In-Reply-To: <29960@nixpkgs.nixlore.dev>
References: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960#issuecomment-4357280409
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't reproduce on current Nix/nixpkgs: `nix-shell -p bash` keeps the running shell as `bashInteractive` (with readline) and only adds `pkgs.bash` to PATH, so the broken-readline / `^[[A` symptom from 2017 is gone. Closing as stale.
