From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 17:18:10 +0000
Message-ID: <31137.c341494724@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341494724
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Interesting, `fetchNodeModules` is deterministic for me. When I refetch after removing `result` and running `nixos-collect-garbage`, it still has the same checksum. 

Could you show the full log? Also I think this relies on https://github.com/NixOS/nixpkgs/commit/f1e81386303d40376bac2b732c6a7347071f6e7f, NPM until recently was not deterministic, see https://github.com/npm/npm/issues/17979#issuecomment-332701215.
