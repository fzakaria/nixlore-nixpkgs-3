From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Mon, 11 May 2020 11:14:22 +0000
Message-ID: <52457.c626638835@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-626638835
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @jtojnar [discovered](https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621231497), this is caused by the lack of a unified system include path in Nixpkgs. We could try to patch that statement so that `-I${includedir}` is added unconditionally; I doubt it would hurt anything.
