From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qrencode is packaged twice
Date: Tue, 01 Jan 2019 16:08:09 +0000
Message-ID: <53133.c450740167@nixpkgs.nixlore.dev>
In-Reply-To: <53133@nixpkgs.nixlore.dev>
References: <53133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53133#issuecomment-450740167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is primarily a library so I would keep it in libraries directory, but it is [commonly packaged](https://repology.org/metapackage/qrencode/versions) without the `lib` prefix so I would drop that.

`autoconf automake libtool` should not be necessary, since the tarball contains pregenerated `configure` script.

libpng is only used for the binary, we split it out into a separate output. SDL is only used for the tests. Neither should be propagated.
