From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 12:02:26 +0000
Message-ID: <71684.rc340034285@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc339598314@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc339598314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340034285
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> +#! /somewhere/python3
> +
> +from __future__ import print_function
> +from xml.sax.saxutils import XMLGenerator

@edolstra I think that the xml/html log help to give context to the log entries and to tie them to the imperative command that is the cause for their generation. It does a very good job at it, with its tree-like rendering.  The only thing that i find strange is the face that when the test fails, it isn't generated. It would be much more useful to understand what happened if we could have it when the test fails
