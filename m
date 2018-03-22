From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Names of Language Specific Packages (such as nodePackages)
Date: Thu, 22 Mar 2018 00:05:28 +0000
Message-ID: <30785.c375135730@nixpkgs.nixlore.dev>
In-Reply-To: <30785@nixpkgs.nixlore.dev>
References: <30785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30785#issuecomment-375135730
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However it actually doesn't find the nodePackages.js-beautify. It does find the python packaged version of js-beautify as it is installable from python packages and from node packages.

This is because those packages are not put into the binary cache. Nix-index has no way of finding what's in them until they are built.

See https://github.com/NixOS/nixpkgs/commit/d008513af25f264accdbd4f496bfe13803e28190
