From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 05 Nov 2019 09:14:00 +0000
Message-ID: <71684.rc342449900@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc339598314@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc339598314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r342449900
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> +#! /somewhere/python3
> +
> +from __future__ import print_function
> +from xml.sax.saxutils import XMLGenerator

That was done on purpose to unblock issues with Hydra IIRC.     Test reports on success aren't interesting at all.  I like to have them on failure, but it was removed by Eelco quite a few years ago.  something with unblocking things on Hydra; i don't remember the exact details. Maybe @edolstra can shed a light on it.

Personally I must say i find it rather hard to figure out _why_ a test failed when it fails at the moment as there is no nice structured report.
