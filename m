From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not apply UID/GID change when mutableUsers = false
Date: Wed, 06 Jan 2016 14:28:11 +0000
Message-ID: <12170.c169336157@nixpkgs.nixlore.dev>
In-Reply-To: <12170@nixpkgs.nixlore.dev>
References: <12170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12170#issuecomment-169336157
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because Nix doesn't know what files are owned by that user and so changing uid would break filesystem permissions.
