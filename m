From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boost 1.70 cmake config broken
Date: Tue, 02 Jun 2020 10:38:12 +0000
Message-ID: <63104.c637451276@nixpkgs.nixlore.dev>
In-Reply-To: <63104@nixpkgs.nixlore.dev>
References: <63104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63104#issuecomment-637451276
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run into this issue and need a quick fix, you can always symlink join `boost` with `boost.dev` to get a derivation with working CMake package config:
```nix
symlinkJoin {
  name = boost.name + "+cmake";
  paths = [ boost boost.dev ];
}
```
