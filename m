From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build
Date: Wed, 07 Aug 2019 17:03:31 +0000
Message-ID: <66229.c519184876@nixpkgs.nixlore.dev>
In-Reply-To: <66229@nixpkgs.nixlore.dev>
References: <66229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66229#issuecomment-519184876
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we wrapping in `installPhase`?
I don't think the proper values would even be collected at that phase. It should be `postFixup`.
