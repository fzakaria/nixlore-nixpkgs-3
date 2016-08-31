From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't force-break SSL applications in shells
Date: Wed, 31 Aug 2016 18:20:34 +0000
Message-ID: <15571.c243854191@nixpkgs.nixlore.dev>
In-Reply-To: <15571@nixpkgs.nixlore.dev>
References: <15571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15571#issuecomment-243854191
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we could do another 1.11 maintenance release with the `IN_NIX_SHELL` change, but since it's a potential breaking change, I'm not sure if it's a good idea...

Another possibility is to have `nix-shell` propagate `SSL_CERT_FILE`, just like it does for `TZ`.
