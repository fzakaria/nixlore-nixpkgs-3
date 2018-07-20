From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn: document how to import an external config
Date: Fri, 20 Jul 2018 07:23:47 +0000
Message-ID: <43676.c406512415@nixpkgs.nixlore.dev>
In-Reply-To: <43676@nixpkgs.nixlore.dev>
References: <43676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43676#issuecomment-406512415
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea.

1. The user could, and should specify `config = "config /path/to/ovpn"` as is.

2. Interpolating `configFile` as a path will mean that it gets imported to the store, rather silently even, and render any secrets within world-readable on the system. (#24288)

(2) could be fixed by liberally applying toString to ensure that this doesn't happen, but then we're back to essentially method (1) anyway. I think this could be better fixed by simply documenting the use of `config = " config ..."` as it's a common pattern anyway. What do you think?
