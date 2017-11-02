From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: strip embedded file name
Date: Thu, 02 Nov 2017 00:02:10 +0000
Message-ID: <31080.c341279207@nixpkgs.nixlore.dev>
In-Reply-To: <31080@nixpkgs.nixlore.dev>
References: <31080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31080#issuecomment-341279207
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I guess there are reasons why files aren't compiled in store directly. For example, it's not possible to hook into setup.py to do exactly that.

Probably remove all .pyc in `postInstall` phase and then run compiler for whole `$out`? @FRidh you may know why that doesn't happen.
