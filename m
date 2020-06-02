From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Tue, 02 Jun 2020 09:53:57 +0000
Message-ID: <66277.c637429616@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-637429616
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't patchelf+strip due to patchelf 0.9 bug, but https://github.com/NixOS/patchelf/issues/170 prevents us from upgrading to 0.10. I'd recommend just removing files from the aarch64 binary.

As for splitting outputs, If I'm reading [source](https://github.com/NixOS/hydra/blob/master/src/hydra-queue-runner/build-remote.cc#L406) correctly Hydra counts all outputs against the limit, which also makes quite sense. So we're back to deleting profiled builds.
