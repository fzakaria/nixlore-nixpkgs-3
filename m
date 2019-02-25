From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot mix incompatbile Qt library after commit af6b20c (release 18.09)
Date: Mon, 25 Feb 2019 14:47:13 +0000
Message-ID: <55994.c467038055@nixpkgs.nixlore.dev>
In-Reply-To: <55994@nixpkgs.nixlore.dev>
References: <55994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55994#issuecomment-467038055
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe there is some old software in your system?  In any case, checking for that is always the same, e.g. `nix-store -qR /run/current-system | grep qt` and search for version 5.11.1.

Other than that, if you installed anything via `nix-env` as root, it should show up under `/nix/var/nix/profiles/default`, and you can check for old qt stuff there as well with `nix-store -qR /nix/var/nix/profiles/default |grep qt`.  If you find one, you can use `nix-store -q --references ...` on the store path in question to see what depends on it.

These are the three "roots", that I know of, which have an influence on your runtime environment as a user.

As a test, you could also try and see whether you get the same behavior using a fresh user.
