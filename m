From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sage build is broken
Date: Thu, 05 Mar 2020 23:55:03 +0000
Message-ID: <81449.c595504310@nixpkgs.nixlore.dev>
In-Reply-To: <81449@nixpkgs.nixlore.dev>
References: <81449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81449#issuecomment-595504310
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is actually caused by some breakage: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.sageWithDoc.x86_64-linux

It rebuilds every time because unfortunately nix doesn't cache failures. It only notices that sage is not available in the binary caches (since the build fails) and then tries to build it locally.

Do those local builds actually succeed?
