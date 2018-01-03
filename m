From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: All python plugins broken
Date: Wed, 03 Jan 2018 07:02:50 +0000
Message-ID: <33366.c354947863@nixpkgs.nixlore.dev>
In-Reply-To: <33366@nixpkgs.nixlore.dev>
References: <33366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33366#issuecomment-354947863
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to add it to [`path`](https://nixos.org/nixos/options.html#systemd.services.%3Cname%3E.path) attribute of the [systemd service](https://github.com/NixOS/nixpkgs/blob/abcb639df1682cbf65a007174b8be78cb6428d52/nixos/modules/services/monitoring/netdata.nix#L49-L67). Or even better, patch the [plugin loader](https://github.com/firehol/netdata/blob/c9f57acfc98aba2a660522c1e35412706a181dba/plugins.d/python.d.plugin#L2-L3) to use python:

```diff
--- a/plugins.d/python.d.plugin
+++ b/plugins.d/python.d.plugin
@@ -1,6 +1,4 @@
-#!/usr/bin/env bash
-'''':; exec "$(command -v python || command -v python3 || command -v python2 ||
-echo "ERROR python IS NOT AVAILABLE IN THIS SYSTEM")" "$0" "$@" # '''
+#!/usr/bin/env python3
 
 # -*- coding: utf-8 -*-
 # Description:
```
