From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Wed, 20 Nov 2019 19:13:43 +0000
Message-ID: <70910.c556265809@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-556265809
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I think Tensorflow 2.0 does not provide a C library yet:

> Note: There is no libtensorflow support for TensorFlow 2 yet. It is expected in a future release.

https://www.tensorflow.org/install/lang_c

Which means that the graphs created with Tensorflow 2.0 (in contrast to v2 compat in 1.15.0) cannot be used with some bindings yet (eg. the Rust binding uses libtensorflow).
