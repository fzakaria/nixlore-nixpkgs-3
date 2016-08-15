From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: error when local url is a string
Date: Mon, 15 Aug 2016 10:30:12 +0000
Message-ID: <17747.c239773102@nixpkgs.nixlore.dev>
In-Reply-To: <17747@nixpkgs.nixlore.dev>
References: <17747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17747#issuecomment-239773102
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't really surprise me if you have sandboxed builds turned on. If you make it a path, the Nix infrastructure will take care of taking the external path and injecting it into the store, but if you don't, Nix has no way of knowing that the string should be accessible from within the sandbox.

If you aren't running sandboxed, then I agree that this is probably a bug.
