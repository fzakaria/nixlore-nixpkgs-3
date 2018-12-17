From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Mon, 17 Dec 2018 20:31:55 +0000
Message-ID: <45960.c447988481@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-447988481
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we had a huge bump at https://hydra.nixos.org/eval/1495549

Many are propagated from https://hydra.nixos.org/build/85961701 which failed with "Log limit exceeded" and "building of '/nix/store/5awxqywjwjldazlzls4jslgm1l828hb3-nbd-3.18' killed after writing more than 67108864 bytes of log output" despite not writing 6MB to the log in the web UI. Possible hydra issue? @grahamc
