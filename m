From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tar references gzip out of the path.
Date: Wed, 09 Mar 2016 06:46:41 +0000
Message-ID: <13783.c194141495@nixpkgs.nixlore.dev>
In-Reply-To: <13783@nixpkgs.nixlore.dev>
References: <13783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13783#issuecomment-194141495
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is in stdenv, but sometimes if you build your own path it doesn't include stdenv. If the hope that it uses the gzip from stdenv on purpose it should probably reference `/run/current-system/sw/bin` explicitly although I guess that would break it on non-NixOS systems.
