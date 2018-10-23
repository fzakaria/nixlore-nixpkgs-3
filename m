From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17, add NixOS module
Date: Tue, 23 Oct 2018 15:00:32 +0000
Message-ID: <48289.c432283577@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289#issuecomment-432283577
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, I think that all service modules should have `package` options. This significantly reduces coupling between Nixpkgs and NixOS (this is a kind of dependency injection), between implementation and interface.

Primary use case is freezing specific version in your overlay with a different attr name. Without package option, you're stuck with shadowing the original package, which might cause unnecessary rebuilds if something else depends on that same package.

Secondary use case is that it allows to maintain multiple versions/flavors of the package in Nixpkgs while having a single NixOS module. Assumption that it is not the case doesn't hold over time.
