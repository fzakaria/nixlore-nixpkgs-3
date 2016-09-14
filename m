From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetch-bower fails fetching components when run under nix-build
Date: Wed, 14 Sep 2016 23:20:14 +0000
Message-ID: <18454.c247186670@nixpkgs.nixlore.dev>
In-Reply-To: <18454@nixpkgs.nixlore.dev>
References: <18454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18454#issuecomment-247186670
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to reproduce:

```
nix-shell --pure -p nodePackages.bower2nix --command "fetch-bower jquery"     
```

Expected output: bower package info json.
Actual output: nothing, not even an error message.
