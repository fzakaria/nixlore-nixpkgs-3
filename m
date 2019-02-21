From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: fix regression in NixOS after update to 11.2
Date: Thu, 21 Feb 2019 17:00:46 +0000
Message-ID: <56146.c466079606@nixpkgs.nixlore.dev>
In-Reply-To: <56146@nixpkgs.nixlore.dev>
References: <56146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56146#issuecomment-466079606
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this, I'll keep it in mind next time I consider merging psql. For PG12+, can we do:

```
psqlSchema = lib.versions.major version;
```

https://github.com/NixOS/nixpkgs/blob/dd269b462897883f4e09bb23f29969ef487f7e56/lib/versions.nix#L18
