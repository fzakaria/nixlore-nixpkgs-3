From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Tue, 23 Aug 2016 17:36:31 +0000
Message-ID: <11484.c241812288@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-241812288
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fun fact while rebasing: 3d16af70bf894ce15ec9bdcad3c9ac736dc43630 sorts
fileSystems for completely irrelevant reasons so that "/" gets to be the
first one.

I say this shows that they should be topologically sorted in
nix-expressions anyway.
