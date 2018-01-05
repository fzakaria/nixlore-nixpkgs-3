From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tigervnc doesn't build on unstable
Date: Fri, 05 Jan 2018 16:37:42 +0000
Message-ID: <33463.c355601151@nixpkgs.nixlore.dev>
In-Reply-To: <33463@nixpkgs.nixlore.dev>
References: <33463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33463#issuecomment-355601151
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously [this change](https://github.com/NixOS/nixpkgs/commit/8aecafcf5e53c1511a567b4d6e3a11b573d6b9aa) switched `--disable-glx` to `--enable-glx` but makes no mention of it.

Some quick testing shows that:

* `--enable-composite` and `--enable-glx` => success
* `--disable-composite` and `--disable-glx` => success

I'm not sure which is the right way to go, but both fix the build.

Related: will submit PR for enabling parallel building here too
