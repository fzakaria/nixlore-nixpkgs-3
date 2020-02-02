From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mkShell is executing scripts added to buildInputs
Date: Sun, 02 Feb 2020 10:46:21 +0000
Message-ID: <79061.c581122790@nixpkgs.nixlore.dev>
In-Reply-To: <79061@nixpkgs.nixlore.dev>
References: <79061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79061#issuecomment-581122790
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intentional. Scripts as `buildInputs` are used as setup hooks, i.e. stdenv's setup sources them (doesn't just execute them) so they can provide additional functionality to a build. Don't nix-shell expressions you don't trust :)
