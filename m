From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Thu, 12 Jan 2017 18:02:04 +0000
Message-ID: <21820.c272235784@nixpkgs.nixlore.dev>
In-Reply-To: <21820@nixpkgs.nixlore.dev>
References: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820#issuecomment-272235784
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WDYT?

IMO the point of `--pure` is precisely **not** to pick up all the stuff you normally have in your environment, including path to whatever locale archive your system is using at that moment.

The package including all theoretically-supported locales is very big, so typically you don't want packages to depend on it (i.e. contain a reference to it).
