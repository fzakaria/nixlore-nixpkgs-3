From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 19 Oct 2021 13:03:32 +0000
Message-ID: <71684.rc731842743@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc339598945@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc339598945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r731842743
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> +#! /somewhere/python3
> +
> +from __future__ import print_function
> +from xml.sax.saxutils import XMLGenerator
> +import atexit
> +import _thread

@tfc 

What as the reason for using the low level threading API there? This was never answered in the thread and currently interpreter shutdowns are failing with some Python internal buffering error...
