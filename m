From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: propagate openssl and libuv
Date: Wed, 01 Jan 2020 03:41:57 +0000
Message-ID: <76717.c570018038@nixpkgs.nixlore.dev>
In-Reply-To: <76717@nixpkgs.nixlore.dev>
References: <76717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76717#issuecomment-570018038
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But practical use of libwebsockets requires these dependencies, no?

The added closure size seems marginal to me:
```zsh
nix path-info -Sh ./result # after                           
/nix/store/10wc552m2xacsaqfab5vac65ihp8gjsz-libwebsockets-3.2.0	 188.5M

nix path-info -Sh ./result # before
/nix/store/0xdhyq4hj6ypa0lrsqnasz5cnjcjxr61-libwebsockets-3.2.0	 186.4M
```

If this is an issue we should take upstream, this could just be a stopgap... :man_shrugging:
