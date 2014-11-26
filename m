From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell creates invalid store paths which is inconsitent with nix-build behavior
Date: Wed, 26 Nov 2014 10:29:35 +0000
Message-ID: <5132.c64543640@nixpkgs.nixlore.dev>
In-Reply-To: <5132@nixpkgs.nixlore.dev>
References: <5132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5132#issuecomment-64543640
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behaviour. You can't create valid paths with `nix-shell` because there is no guarantee whatsoever that an interactive build via `nix-shell` produces the same result as the actual build.

(However, if you really want to, there is the undocumented command `nix-store --register-validity` to mark a path as valid.)
