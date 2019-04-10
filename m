From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 10 Apr 2019 18:51:12 +0000
Message-ID: <58464.c481817354@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-481817354
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why can't we depend on the network being up? 
Because networkd / networking isn't configured yet? You can make that part of the base image config.   Then the metadata retrieval systemd unit just blocks until it can reach the metadata server and you make it a `RequiredBy=metadata.target` to make components that wait on the metadata start in the right order.


This is how the coreos digital ocean image works too.
