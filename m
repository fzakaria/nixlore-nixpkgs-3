From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Tue, 22 Jan 2019 14:02:04 +0000
Message-ID: <50763.c456409589@nixpkgs.nixlore.dev>
In-Reply-To: <50763@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#issuecomment-456409589
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I don't see why it matters whether it fails in amazon-init or in `nixos-rebuild`. Either way your configuration doesn't work. Also, `nix-instantiate --eval` is a very shallow test (especially on NixOS modules) - it doesn't actually guarantee that the system configuration works.
