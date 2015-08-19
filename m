From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NAR_info_file_'xxx'_is_signed_by_unknown_key_=E2=80=98hydra?= =?utf-8?q?.nixos.org-1=E2=80=99;_ignoring?=
Date: Wed, 19 Aug 2015 11:28:17 +0000
Message-ID: <9129.c132553822@nixpkgs.nixlore.dev>
In-Reply-To: <9129@nixpkgs.nixlore.dev>
References: <9129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9129#issuecomment-132553822
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Generate a key pair:

```
$ nix-store --generate-binary-cache-key example.org-1 ./secret ./public
```

Add this line to `hydra.conf`:

```
binary_cache_secret_key_file = /path/to/secret
```

And add the contents of `./public` to the `binary-cache-public-keys` option in `nix.conf` on the client machines.
