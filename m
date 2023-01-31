From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: Enable on Darwin systems
Date: Tue, 31 Jan 2023 19:53:47 +0000
Message-ID: <21165.c1410975163@nixpkgs.nixlore.dev>
In-Reply-To: <21165@nixpkgs.nixlore.dev>
References: <21165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21165#issuecomment-1410975163
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was it reverted by https://github.com/NixOS/nixpkgs/commit/ef65353c73bccbedb60603725ca230fd1d4fc2ae ?

It break darwin.opencflite:

```
$ nix build .#darwin.opencflite
error: value is null while a set was expected

       at /nix/store/bp70yjxsfkcamiq5m19phbkjk9rnrm61-source/pkgs/os-specific/darwin/opencflite/default.nix:12:37:

           11|
           12|   configureFlags = [ "--with-uuid=${libuuid.dev}" ];
             |                                     ^
           13|   buildInputs = [ icu tzdata.dev ];
(use '--show-trace' to show detailed location information)
```

@LnL7 

I see the official implementation is open source https://github.com/apple-oss-distributions/xnu/blob/5c2921b07a2480ab43ec66f5b9e41cb872bc554f/libkern/uuid/uuid.c
