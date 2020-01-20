From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] FIDO2 luks support
Date: Mon, 20 Jan 2020 19:17:58 +0000
Message-ID: <77826.c576400937@nixpkgs.nixlore.dev>
In-Reply-To: <77826@nixpkgs.nixlore.dev>
References: <77826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77826#issuecomment-576400937
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's wait until this change is released: https://github.com/shimunn/fido2luks/commit/c4e08413c0022e915807c90c4fcd86dac8b2139c 

It adds `--await-dev` which waits for the device if not connected (default is 15 seconds). We can then get rid of the shell script doing the same (function `wait_fido2key`).
