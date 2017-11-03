From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.apcu: 5.1.2 -> 5.1.8 and enable tests
Date: Fri, 03 Nov 2017 00:19:44 +0000
Message-ID: <31153.c341595641@nixpkgs.nixlore.dev>
In-Reply-To: <31153@nixpkgs.nixlore.dev>
References: <31153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31153#issuecomment-341595641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error you are experience, is probably due being `/bin/sh` not available in sandbox. 
Your `build-sandbox-paths` in `/etc/nix/nix.conf` should normally contain something like `/bin/sh=/nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash`.
