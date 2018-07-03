From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Tue, 03 Jul 2018 01:41:18 +0000
Message-ID: <42864.c401987097@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864#issuecomment-401987097
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto You only have to make sure that `qtbase` is in your `PATH`. If your `nix-shell` is not `--pure`, the `PATH` should be inherited from your shell, so you won't have to change it inside `nix-shell`. Make sure that `nix-shell` uses the same revision of Nixpkgs from which you have installed `qtbase`, otherwise plugins for that version of Qt may not be available or may fail to load. (You don't have to explicitly install `qtbase` as long as you install any application that depends on it, because it is a `propagatedUserEnvPkgs` package.) See also https://github.com/NixOS/nixpkgs/issues/42893#issuecomment-401968471.
