From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: enable module support
Date: Mon, 24 Oct 2016 14:18:52 +0000
Message-ID: <19288.c255753447@nixpkgs.nixlore.dev>
In-Reply-To: <19288@nixpkgs.nixlore.dev>
References: <19288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19288#issuecomment-255753447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good, if this is avoidable, then only one version has to be maintained. Could you build this package using `--keep-failed` and check in the build directory with `ldd`, which library from "/usr/local/lib" is linked against php? You can find all executables/libraries using:

```
find -type f -executable -exec file -i '{}' \; | grep 'x-executable; charset=binary'
```
