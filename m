From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Wed, 01 Nov 2017 11:59:22 +0000
Message-ID: <31080.c341087183@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341087183
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the investigation of the source of the collision. However, embedded file names are necessary for a lot of things, such as displaying source code in the backtraces and finding resources near files. The only issue is with `__init__.py` files of namespace packages, which is solved by `ignoreCollisions = true`.
