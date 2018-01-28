From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Sun, 28 Jan 2018 20:35:03 +0000
Message-ID: <34308.c361093528@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-361093528
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. nix-shell could create one "profile directory" in the nix store, linking all deps into this dir (FHS style) and add it to NIX_PROFILES. Tools running inside this shell can then iterate over NIX_PROFILES.
