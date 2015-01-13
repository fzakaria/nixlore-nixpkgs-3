From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Tue, 13 Jan 2015 03:10:28 +0000
Message-ID: <5714.c69689150@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69689150
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just noticed a meaningful difference in behavior from the old version. the `mv -f` part is actually important, because the function seems to get called on files that already exist in the store (and thus have no write permission, but can be force-written to)
