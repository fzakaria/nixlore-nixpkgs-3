From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Wed, 17 Aug 2016 04:53:39 +0000
Message-ID: <17789.c240313170@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-240313170
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also looks like it's retaining an unnecessary reference to libxml2 (80MB) via `bin/c-index-test`, which appears to be a testing tool that probably doesn't need to be distributed.
