From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rls: 1.31.7 -> 1.34.0
Date: Thu, 25 Apr 2019 08:31:47 +0000
Message-ID: <60181.c486572069@nixpkgs.nixlore.dev>
In-Reply-To: <60181@nixpkgs.nixlore.dev>
References: <60181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60181#issuecomment-486572069
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like macOS build can be fixed with
```diff
- buildInputs = [ openssh openssl curl zlib ];
+ buildInputs = [ openssh openssl curl zlib ] ++ stdenv.lib.optionals stdenv.isDarwin [ libiconv ];
```
