From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] VimPlugins: update redirected repos
Date: Thu, 26 Mar 2020 21:54:05 +0000
Message-ID: <83119.c604706386@nixpkgs.nixlore.dev>
In-Reply-To: <83119@nixpkgs.nixlore.dev>
References: <83119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-604706386
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have any issue at https://github.com/NixOS/nixpkgs/commit/1cb7fb91166aeb657cbc6a54e8f9473f30738d14.

You need to execute that command from the root of your nixpkgs clone (or adapt the `import` statement to point to the `default.nix` at the root).

`nix-build -E 'with import ./default.nix {}; attrname` is essentially equivalent to `nix-build -A attrname`, except that it allows you to use arbitrary expressions instead of `attrname`.
