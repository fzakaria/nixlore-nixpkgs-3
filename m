From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase,keybase-gui: 3.2.2 -> 4.0.0
Date: Tue, 04 Jun 2019 13:14:47 +0000
Message-ID: <62220.c498666386@nixpkgs.nixlore.dev>
In-Reply-To: <62220@nixpkgs.nixlore.dev>
References: <62220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62220#issuecomment-498666386
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be because `buildGoPackage` defines multiple outputs (`outputs = [ "bin" "out" ];` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-packages/generic/default.nix#L232), and the binary ends up in the `bin` one, which gets the `result-bin` symlink. I assume if we were building a go library, the library parts would end up in `out` (symlinked in `result`).

Shall we merge this?
