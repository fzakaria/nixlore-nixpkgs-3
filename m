From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli reads in the environment's PYTHONPATH (it should ignore it to avoid issues when you have PYTHONPATH set inside a nix-shell)
Date: Thu, 10 Dec 2020 01:04:27 +0000
Message-ID: <47900.c742164597@nixpkgs.nixlore.dev>
In-Reply-To: <47900@nixpkgs.nixlore.dev>
References: <47900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47900#issuecomment-742164597
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this should be merged into the official derivation. Wrap the awscli executable to avoid inheriting the PYTHONPATH from the environment. This makes the most sense.

Unless one is actually developing on awscli...
