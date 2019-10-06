From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formatter: init at 0.3.0
Date: Sun, 06 Oct 2019 14:45:56 +0000
Message-ID: <70512.c538754013@nixpkgs.nixlore.dev>
In-Reply-To: <70512@nixpkgs.nixlore.dev>
References: <70512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70512#issuecomment-538754013
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: don't patch in `pkexec`. We have to rely on that being installed because it needs to be setuid which aren't allowed in the nix store. On nixos, if you're using the polkit module, `pkexec` will be in path setuid at `/run/wrappers/bin/pkexec`.
