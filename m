From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: init at 0.44.0
Date: Fri, 24 Jan 2020 20:28:07 +0000
Message-ID: <67226.c578288627@nixpkgs.nixlore.dev>
In-Reply-To: <67226@nixpkgs.nixlore.dev>
References: <67226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67226#issuecomment-578288627
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may also want to consider borrowing [macvim's `sandboxProfile`](https://github.com/NixOS/nixpkgs/blob/07eb21ceaf7a709f3602dd755604b1ce5c53bcdf/pkgs/applications/editors/vim/macvim.nix#L140-L144) as well, which means you can build it locally with `sandbox = relaxed`. The `sandboxProfile` in this case will still block network access, and is written to block access to `/usr/local` (to avoid accidental dependencies on Homebrew).
