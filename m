From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Thu, 07 May 2020 11:47:59 +0000
Message-ID: <86957.c625205835@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-625205835
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c00w doesn't look like it compiles with that patch.

```
go/src/blockbook/bchain/coins/dcr/decredrpc.go:367:3: cannot use 0 (type untyped int) as type string in field value
go/src/blockbook/bchain/coins/dcr/decredrpc.go:369:44: invalid type assertion: infoChainResult.Result.Version.(int) (non-interface type int32 on left)
go/src/blockbook/bchain/coins/dcr/decredrpc.go:640:3: cannot use block.Result.Version (type interface {}) as type json.Number in field value: need type assertion
```
