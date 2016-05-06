From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-method module: use xim for GTK Fcitx
Date: Fri, 06 May 2016 01:47:43 +0000
Message-ID: <15254.c217328685@nixpkgs.nixlore.dev>
In-Reply-To: <15254@nixpkgs.nixlore.dev>
References: <15254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15254#issuecomment-217328685
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is related to `GTK_IM_MODULE` cache problems. (see #14019)
#14568 should fix this problem and is close to merge.

IMHO we shouldn't set `xim` as default as it has issues.
For the record, Fcitx main developer explained the details of xim problems in this [comment](https://github.com/NixOS/nixpkgs/issues/14019#issuecomment-199975128) :

> ... XIM is extremely outdated (90s), buggy (synchronous call everywhere, can easily freeze app if input method server quits), unmaintained (many TODOs in source which is never implemented for years), and lacks of important features comparing with what an native im module can provides, e.g. surrounding text support which is commonly used in Japanese input method.
