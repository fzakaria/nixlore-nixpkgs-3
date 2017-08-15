From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages stdenv broken on master and unstable, can't find C++ headers?
Date: Tue, 15 Aug 2017 17:26:24 +0000
Message-ID: <28223.c322532554@nixpkgs.nixlore.dev>
In-Reply-To: <28223@nixpkgs.nixlore.dev>
References: <28223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28223#issuecomment-322532554
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 noticed that the logic would only apply if that variable was undefined, not empty. But `add-flags.sh` now ensures that it is defined (and empty if not otherwise defined). The best solution would be to handle the default in `add-flags` so there's no empty fallback at any point.
