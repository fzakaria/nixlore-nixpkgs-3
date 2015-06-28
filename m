From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musl missing dynamic-linking
Date: Sun, 28 Jun 2015 14:38:59 +0000
Message-ID: <8543.c116287037@nixpkgs.nixlore.dev>
In-Reply-To: <8543@nixpkgs.nixlore.dev>
References: <8543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8543#issuecomment-116287037
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it will be as simple as modifying `musl-gcc.specs`, this line:

```
-dynamic-linker /lib/ld-musl-x86_64.so.1 -nostdlib %{shared:-shared} %{static:-static} %{rdynamic:-export-dynamic}
```

needs to point to the nix store and `/lib/ld-musl-x86_64.so.1` needs to be in the store.
