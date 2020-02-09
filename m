From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Google Chrome need new maintainers
Date: Sun, 09 Feb 2020 11:46:16 +0000
Message-ID: <78450.c583835808@nixpkgs.nixlore.dev>
In-Reply-To: <78450@nixpkgs.nixlore.dev>
References: <78450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78450#issuecomment-583835808
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a result I was wondering if it could make sense to add a Hydra job for a branch like chromium-stable which we would push to after the build is fine on master (but I haven't really thought this trough yet). The advantage would be that the result would already be in the official binary cache, which might simplify testing a bit (especially if we had multiple testers) and we could check if the aarch64 builds on nixos-stable succeed. But Hydra builds do also take ~24h IIRC (and there might be additional drawbacks like evaluation overhead, management, etc.).

This should definitely be fine. We have this also for other things, like Python and Haskell packages set. We would need then a `pkgs/top-level/release-chromium.nix` and a Hydra job. I can't create the Hydra job though. Those with write privileges can then (force-)push to that branch.
