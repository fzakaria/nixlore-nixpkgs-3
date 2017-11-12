From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Sun, 12 Nov 2017 18:34:44 +0000
Message-ID: <30882.r74519860@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#pullrequestreview-74519860
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lzip: configureFlags, which seems a brittle approach by not using our wrapper?!?

While it's true that there are cases where the default `configureFlags` could be improved, note that the particular case of `lzip` is a bit odd since it's not actually an `autoconf` script. It seems that `lzip` rolled it's own (mostly autoconf-compatible) configure script.
