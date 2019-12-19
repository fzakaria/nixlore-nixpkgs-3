From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Thu, 19 Dec 2019 04:58:57 +0000
Message-ID: <14671.c567333377@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-567333377
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what needs to be done is that the `go-modules.buildPhase` needs to be overridden. Like a `preBuild` hook.

Because that's when `go mod download` is called.

Either that or the `go.mod` must have a patch applied to add that in prior to the source being used. I'm wondering if `go.sum` also needs a patch.

This does not work even if I update `go.mod` and `go.sum`. I think this is not working for overriding caddy. It seems some thing more drastic required.

The `buildGoModule` builder needs to have a better way of adding extra go dependencies.
