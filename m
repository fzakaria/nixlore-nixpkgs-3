From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python says it cannot find SetupTools
Date: Tue, 23 May 2017 06:55:34 +0000
Message-ID: <25984.c303307258@nixpkgs.nixlore.dev>
In-Reply-To: <25984@nixpkgs.nixlore.dev>
References: <25984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25984#issuecomment-303307258
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think that's asking for trouble. If you have one version of the interpreter along with packages installed in systemPackages, and then another, ABI-incompatible one, installed with nix-env, then you're going to get some funny errors. This is quite a realistic scenario since what you install with nix-env doesn't have to be of the same channel/version as what you install globally.
