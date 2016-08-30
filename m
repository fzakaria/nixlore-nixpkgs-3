From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 30 Aug 2016 18:14:03 +0000
Message-ID: <17933.c243529943@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-243529943
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks, this is indeed a valid point in favor of `ExecStart/Stop`.

@zx2c4 Please let me know if you think `ExecStart` is preferable over `script` for this module.

Update:

`ExecStart` needs simple commands and will fail with anything that use shell notations like `2>/dev/null || true` or `printf 'nameserver 10.200.100.1' |`.

So as an unfortunate result, the usage of `ExecStart` will limit the possibilities of `pre/postSetup`.

I tend to think that the flexibility provided by `script` surpass the possible advantages of `ExecStart` in this module case.
