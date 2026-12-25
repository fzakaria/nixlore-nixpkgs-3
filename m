From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.gnupg: doesn't add pinentry-qt to environment.systemPackages
Date: Fri, 25 Dec 2026 12:17:25 +0000
Message-ID: <455719.c8065825152@nixpkgs.nixlore.dev>
In-Reply-To: <455719@nixpkgs.nixlore.dev>
References: <455719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455719#issuecomment-8065825152
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with pinentry-qt and pinentry-gnome3 1.3.2 on recent nixpkgs.

programs.gnupg.agent.pinentryPackage already sets pinentry-program to the absolute Nix store path in /etc/gnupg/gpg-agent.conf. Both executables work without being present in $PATH, so adding pinentry to environment.systemPackages is unnecessary.

This was also discussed in #90214.

Given that the original reporter confirmed that pinentry worked after restarting, I'm closing this as intended behavior. Feel free to reopen with a reproducer if the issue persists.
