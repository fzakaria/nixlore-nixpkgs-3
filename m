From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Wed, 31 Aug 2016 05:59:19 +0000
Message-ID: <17933.c243666419@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-243666419
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, `|| true` could have been replaced by:

ExecStart=-${pkgs.iproute2.bin}/ip link del dev ${name}

so this command is allowed to fail.
But the fact that nixos does not accept a list for `ExecStart` also looks problematic to me.
