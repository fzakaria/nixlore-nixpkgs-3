From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Wed, 06 Mar 2019 21:16:11 +0000
Message-ID: <56783.c470279876@nixpkgs.nixlore.dev>
In-Reply-To: <56783@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#issuecomment-470279876
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`propagatedBuildInputs` are not of any use for applications (ignoring Python dependencies). Appindicator is actually used through `typelib` picked up by `gobject-introspection`.
