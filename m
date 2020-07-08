From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Crystal package builder
Date: Wed, 08 Jul 2020 18:50:25 +0000
Message-ID: <67510.c655693701@nixpkgs.nixlore.dev>
In-Reply-To: <67510@nixpkgs.nixlore.dev>
References: <67510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67510#issuecomment-655693701
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally there's some pull step in-which the dependencies defined in the lock file have to manifest themselves as a derivation which then can be consumed downstream.

For go, this is looking at the go.mod file, pulling all the related dependencies, then passing that to the actual build.
