From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 11:14:45 +0000
Message-ID: <71684.rc340015544@nixpkgs.nixlore.dev>
In-Reply-To: <71684.rc339598314@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.rc339598314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340015544
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -0,0 +1,680 @@
> +#! /somewhere/python3
> +
> +from __future__ import print_function
> +from xml.sax.saxutils import XMLGenerator

I think we can drop the XML log file stuff. This was for generating pretty-printed logs with collapsible structure, but I don't think anybody cares about keeping that.
