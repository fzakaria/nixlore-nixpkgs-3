From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.11.2 -> 2.14.1
Date: Sun, 19 Jul 2026 15:43:15 +0000
Message-ID: <537092.c5016334300@nixpkgs.nixlore.dev>
In-Reply-To: <537092@nixpkgs.nixlore.dev>
References: <537092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537092#issuecomment-5016334300
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260719154315.dfe4DL5urHb3mxmkQ-LrwOLOBtK1uAKcVSw310JDo2A@z>

The main issue is that `build_libint` does not produce any output and thus times out:
```
[37/49] Linking CXX executable src/bin/libint/build_libint


error: building of '/nix/store/5jr5r61xvarxlg6xxyvkg741z331qiz0-libint-2.13.1.drv^out' from .drv file timed out after 7200 seconds of silence
```
Is there a way to fix this?
