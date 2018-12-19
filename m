From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 19 Dec 2018 07:59:05 +0000
Message-ID: <51172.c448502983@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-448502983
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no `/usr/bin/env` in the nix sandbox. `/bin/sh` has its own set of problems, in the sandbox it is a stripped down bash, on systems without a sandbox it might be a dash.
