From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Add Go 1.13
Date: Fri, 20 Sep 2019 07:11:21 +0000
Message-ID: <68135.c533437575@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135#issuecomment-533437575
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To disable it we need to set the environment variable
GONOSUMDB=*
See https://golang.org/cmd/go/#hdr-Module_configuration_for_non_public_modules
This is probably safe since we are encoding the hash already. I think this may be something weird with conftest since they do a bunch of overrides and I suspect one of their downloads somehow includes some constantly changing files (the tile directory).
