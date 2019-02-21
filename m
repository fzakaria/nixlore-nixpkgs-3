From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktouch: fix build failure due to dependecy missing
Date: Thu, 21 Feb 2019 22:04:49 +0000
Message-ID: <56103.c466185736@nixpkgs.nixlore.dev>
In-Reply-To: <56103@nixpkgs.nixlore.dev>
References: <56103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56103#issuecomment-466185736
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it run for you? For me it exits with

> > can't find resource: "schemata/data.xsd"

KTouch is one of the Qt applications heavily suffering from environment impurities. It needs to be installed into your user/ system environment, e.g. using `nix-env`. `nix-shell` alone does not suffice.
I verified that this KTouch build runs correctly when installed using `nix-env`
