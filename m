From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinydns: port test to python
Date: Fri, 08 Nov 2019 16:27:18 +0000
Message-ID: <73059.c551895047@nixpkgs.nixlore.dev>
In-Reply-To: <73059@nixpkgs.nixlore.dev>
References: <73059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73059#issuecomment-551895047
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some flakyness in the tests, as sometimes `tinydns.service` wanted to bind before `network.target` was reached. Fixed by adding a `after` line to the `tinydns.service` defined in the NixOS module.
