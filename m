From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Fri, 16 Nov 2018 22:16:54 +0000
Message-ID: <48911.c439546097@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-439546097
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to compile this using `meta.timeout = 1800;` in `pkgs/development/web/nodejs/nodejs.nix` locally (previously I had a sudden abort during install phase as well).

The `nix-build` manual says the `timeout = 0` means no timeout. Would it be possible to test this folks? I'd recommend to set a high timeout to allow getting `nodejs ` built on Hydra.
