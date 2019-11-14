From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.13.1 -> 2.14.0
Date: Thu, 14 Nov 2019 04:59:55 +0000
Message-ID: <73339.c553724991@nixpkgs.nixlore.dev>
In-Reply-To: <73339@nixpkgs.nixlore.dev>
References: <73339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73339#issuecomment-553724991
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error happens because in `buildGoPackage` the go command tries to build the module in the checkPhase, and fails with invalid certificate. Fixed in https://github.com/NixOS/nixpkgs/pull/73380
