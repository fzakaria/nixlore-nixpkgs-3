From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvmi: fix libxenctrl dynamic loading
Date: Tue, 04 Sep 2018 10:13:04 +0000
Message-ID: <45865.c418314213@nixpkgs.nixlore.dev>
In-Reply-To: <45865@nixpkgs.nixlore.dev>
References: <45865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45865#issuecomment-418314213
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please test if this fixes your dlopen issue.

Works like a charm! Thank you very much.
I've added a `libVersion` field as apparently they aren't consistent when it comes to versioning the shared objects. In addition to that, the fix-up is only done when Xen support is requested.
