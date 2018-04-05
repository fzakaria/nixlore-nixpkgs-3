From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RDY] pygccxml + castxml + pybindgen
Date: Thu, 05 Apr 2018 10:48:52 +0000
Message-ID: <30473.c378895839@nixpkgs.nixlore.dev>
In-Reply-To: <30473@nixpkgs.nixlore.dev>
References: <30473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30473#issuecomment-378895839
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added pybindgen so as to support python bindings in https://github.com/NixOS/nixpkgs/pull/31346 (they released ns3.28 and fixed some problems in the build so I can finally update that PR). 
The maintainer of pygccxml clearly stated that the tests were tailored for its CI & when updating castxml, it went from 4 to 96 errors mostly because it checks the generated gcc command lines and nixos adds its own path -isystem ... that confuses the regexes. So I disabled the tests in both case.
I marked the PR as ready.
