From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide options for storing secrets outside the Nix store
Date: Wed, 15 Nov 2017 21:13:21 +0000
Message-ID: <24288.c344729999@nixpkgs.nixlore.dev>
In-Reply-To: <24288@nixpkgs.nixlore.dev>
References: <24288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24288#issuecomment-344729999
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation shouldn't be too difficult. I think we should have three types:

- `path`: any kind of absolute path
- `nonStorePath`: path that must NOT be in nix store
- ` storePath`: path that must be in nix store

Note: `types.package` means a derivation path, but not a path within it.
