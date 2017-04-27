From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 0.9.4 -> 0.9.5
Date: Thu, 27 Apr 2017 18:03:13 +0000
Message-ID: <24131.c297792842@nixpkgs.nixlore.dev>
In-Reply-To: <24131@nixpkgs.nixlore.dev>
References: <24131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24131#issuecomment-297792842
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin yup, i can certainly do another PR to better fix this, as buildbot-0.9.6 just came out.  Note that the big list of python paths in the module (the systemd unit environment), is due to calling `twistd` natively in `ExecStart`, and so im not sure exactly how else to let twisted know about these paths.
