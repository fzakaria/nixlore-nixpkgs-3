From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: 8.9.9 -> 8.10.17
Date: Thu, 05 Sep 2019 03:03:07 +0000
Message-ID: <68067.r283996087@nixpkgs.nixlore.dev>
In-Reply-To: <68067@nixpkgs.nixlore.dev>
References: <68067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68067#pullrequestreview-283996087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM (some suggestions)
leaf package

```
[3 built, 15 copied (226.5 MiB), 27.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68067
1 package were build:
libphonenumber
```

I think the darwin build might work if you did something like:
```
buildInputs = [...]
++ stdenv.lib.optionals stdenv.isDarwin [ libiconv CoreFoundation ];
```
seems to not be able to link against corefoundation

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
