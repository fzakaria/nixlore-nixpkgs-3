From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow: protobuf-3.0.0-beta-2 not supported for interpreter python3.5m
Date: Sun, 27 Nov 2016 08:30:41 +0000
Message-ID: <20738.c263108631@nixpkgs.nixlore.dev>
In-Reply-To: <20738@nixpkgs.nixlore.dev>
References: <20738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20738#issuecomment-263108631
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Occasionally packages are not supported on certain interpreter versions either by upstream, or by our maintainer. In such cases the packages are explicitly disabled for these interpreter versions.

In this case `disabled = isPy3k || isPyPy;` was added to the function that builds the `protobuf` Python package. I don't know whether `protobuf` works on Python 3.x. Does it? If so, the expression can be fixed.

If you want to see this package working with Python 3.x I suggest opening a PR instead.
