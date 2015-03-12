From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do these errors differ in nix-env and nix-shell?
Date: Thu, 12 Mar 2015 11:56:15 +0000
Message-ID: <6769.c78466564@nixpkgs.nixlore.dev>
In-Reply-To: <6769@nixpkgs.nixlore.dev>
References: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769#issuecomment-78466564
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first error in nix-shell is because you cannot install anything, as you don't have permission to mutate the nix store. You can't installPhase from within nix-shell with a nix-daemon setup, because the store is owned by root.

The second error is because it doesn't hit the error of nix-shell, it can mutate the nix store so it goes forward. Then it wants to mutate something in /etc but has no permission to do so.
