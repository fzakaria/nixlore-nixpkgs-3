From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: add helper to bring dev pkgs in for compilition
Date: Tue, 10 Dec 2019 20:23:54 +0000
Message-ID: <75453.c564237864@nixpkgs.nixlore.dev>
In-Reply-To: <75453@nixpkgs.nixlore.dev>
References: <75453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75453#issuecomment-564237864
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wrapper seems rather opinionated. It uses rustup instead of rustc. It only takes pkg-config's setup-hook into account but ignores all environment variables set are set by other packages i.e CC/CXX/NIX_CFLAGS_COMPILE/NIX_LDFLAGS/CMAKE_LIBRARY_PATH. Also one would need to either pack all non-rust dependencies into this wrapper or use a nix-shell again to get additional dependencies. This does not quite fit the design of nix and nixpkgs. I don't think we should have it in nixpkgs.
