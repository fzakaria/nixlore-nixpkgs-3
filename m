From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Tue, 09 Apr 2019 17:23:34 +0000
Message-ID: <49783.c481350460@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-481350460
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is we don't know whether the configuration on disk containing database connection information (`${cfg.home}/config/config.php`) differs from the one that would be generated through an installation via `${occInstallCmd}`- we don't render the configuration on our own, but the installer writes it out as a side-effect.

If I'm not missing something obvious, checking configuration changes would translate to parsing/evaluating config.php on every nextcloud startup as an `ExecStartPre`, comparing every "interesting" key with the one provided through nixos configuration, and eventually then bailing out if they differ.
I'm not sure if that's a road we'd like to go and keep up to date, while the underlying bug is a missing distinction between configuration and state upstream…
