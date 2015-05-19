From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellng: Cannot enter a build environment for GTK3
Date: Tue, 19 May 2015 14:01:54 +0000
Message-ID: <7904.c103507777@nixpkgs.nixlore.dev>
In-Reply-To: <7904@nixpkgs.nixlore.dev>
References: <7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7904#issuecomment-103507777
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you've hit https://github.com/NixOS/cabal2nix/issues/145. Your `shell.nix` sets `gtk3 = null`, which effectively breaks the build. What happens if you edit that line to say `inherit (pkgs) gtk3` instead? Does that help?
