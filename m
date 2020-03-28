From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib: introduce binPath
Date: Sat, 28 Mar 2020 10:08:32 +0000
Message-ID: <67392.c605423741@nixpkgs.nixlore.dev>
In-Reply-To: <67392@nixpkgs.nixlore.dev>
References: <67392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67392#issuecomment-605423741
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flakes are introducing a similar idea so maybe it's worth resurrecting this.

```nix
{ drv, name ? drv.pname or drv.name, exePath ? "/bin/${name}" }:
{
   type = "app";
   program = "${drv}${exePath}";
}
```
