From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url --unpack needs unzip or it fails
Date: Fri, 24 Mar 2017 08:43:57 +0000
Message-ID: <24213.c288964629@nixpkgs.nixlore.dev>
In-Reply-To: <24213@nixpkgs.nixlore.dev>
References: <24213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24213#issuecomment-288964629
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in Nix, it should claim dependency on `unzip` at runtime: https://github.com/NixOS/nix/blob/master/src/nix-prefetch-url/nix-prefetch-url.cc#L173
