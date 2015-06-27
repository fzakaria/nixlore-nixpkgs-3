From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Sat, 27 Jun 2015 16:18:55 +0000
Message-ID: <8291.c116092915@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-116092915
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash is wrong now. When you test, you can remove the sources that are already in the store using something like

```
nix-store --delete /nix/store/yl113xcfsy3bm73fz5cisishhyy6rxha-bitstring-f1673f8
```

I don’t really understand what’s going on, but the following works for me:

```
  src = fetchgit {
    url = "https://code.google.com/p/bitstring/";
    rev = "f1673f86fd35";
    sha256 = "1lh97qf1b7mq64pxkphr2w91ri5hfwg58cpjb2xd8a453c9jylw4";
  };
```

Same hash as before, the rev is a little bit shorter.
