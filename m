From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i2c-tools, read-edid: New packages
Date: Mon, 15 Jun 2015 07:20:49 +0000
Message-ID: <7880.c111964215@nixpkgs.nixlore.dev>
In-Reply-To: <7880@nixpkgs.nixlore.dev>
References: <7880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7880#issuecomment-111964215
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because that installs a file `include/linux/i2c-dev.h`, which conflicts with a file from the kernel headers package. So I'd imagine placing `i2c-tools` in `buildInputs` and doing `#include <linux/i2c-dev.h>` could lead to silently including the wrong file. I added a comment about that (and rebased to fix the merge conflict).

Fedora deletes the include as well, and debian does `dpkg-divert --package libi2c-dev --divert /usr/include/linux/i2c-dev.h.kernel --rename /usr/include/linux/i2c-dev.h` (ugh!).
