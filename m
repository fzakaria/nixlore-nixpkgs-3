From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simple application with haskell and sdl2 segfaults
Date: Fri, 13 Oct 2023 09:51:28 +0000
Message-ID: <39965.c1761238212@nixpkgs.nixlore.dev>
In-Reply-To: <39965@nixpkgs.nixlore.dev>
References: <39965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39965#issuecomment-1761238212
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure anymore, but I consider it good practice to use `haskellPackages.ghcWithPackages (pkgs: with pkgs; [sdl2])` for such situations. In general, when a Haskell library needs a non-Haskell dependency (OpenGL, PulseAudio, ...), I usually just install that Haskell library via nix with `ghcWithPackages`, and that usually works.
