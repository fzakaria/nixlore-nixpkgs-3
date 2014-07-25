From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 14:22:02 +0000
Message-ID: <2450.c50155665@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50155665
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 
We don't need a wrapper script anyway if we include input methods as dependencies of the GTK+. GTK+ creates an `immodules.cache` containing the paths to the shared library files of the input methods at `$out/lib/gtk-2.0/2.10.0/immodules.cache` or `$out/lib/gtk-3.0/3.0.0/immodules.cache` at build time. GTK+ reads immodules.cache in its lib directory by default.
