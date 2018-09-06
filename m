From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pyopenssl: Disable some tests, for libressl support.
Date: Thu, 06 Sep 2018 02:44:53 +0000
Message-ID: <46072.c418945857@nixpkgs.nixlore.dev>
In-Reply-To: <46072@nixpkgs.nixlore.dev>
References: <46072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46072#issuecomment-418945857
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would do `lib.hasPrefix "libressl" openssl.meta.name`

That is amazing! I didn't know about that. Thanks.

I've redone everything. Is this more like it? It now only disables tests as necessary (@oxij), and uses pytest's `-k` option to disable the tests instead (@Mic92).
