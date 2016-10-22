From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd.timers: automatically convert string to list
Date: Sat, 22 Oct 2016 22:50:02 +0000
Message-ID: <19668.c255558699@nixpkgs.nixlore.dev>
In-Reply-To: <19668@nixpkgs.nixlore.dev>
References: <19668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19668#issuecomment-255558699
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `startAt = optionalString false x` generates invalid timer units (used by nixos-upgrade and nix-gc), which is kind of a regression. Not sure if we want to handle this in the `apply` or change those uses of `optionalString` to `optional`?

As for deprecating `startAt` as strings, the new `mkChangedOptionModule` might fit the bill.
