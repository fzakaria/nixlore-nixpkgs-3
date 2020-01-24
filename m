From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Fri, 24 Jan 2020 20:27:09 +0000
Message-ID: <67226.c578288295@nixpkgs.nixlore.dev>
In-Reply-To: <67226@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#issuecomment-578288295
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build relies on Xcode, so yes, it will fail in the sandbox.

@bdesham You can set `meta.hydraPlatforms = [];` to avoid having hydra waste time building it. This is [what macvim does](https://github.com/NixOS/nixpkgs/blob/07eb21ceaf7a709f3602dd755604b1ce5c53bcdf/pkgs/applications/editors/vim/macvim.nix#L152).
