From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 09:04:17 +0000
Message-ID: <7801.c100824398@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100824398
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add `legacyGUI = false` to the `mkvtoolnix-cli` override (in `all-packages.nix`) ?
I think this is needed so the `assert legacyGUI -> withGUI && wxGTK != null;` works correctly.
