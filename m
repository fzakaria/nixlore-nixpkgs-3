From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 23 Nov 2017 19:06:29 +0000
Message-ID: <31150.c346684172@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346684172
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where to add `verbose = true;`? I changed carnix.nix to read

```
    carnix_0_4_8_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
      verbose = true;
```

but that doesn't seem to add any new information.

`nix-shell -p sqlite` and then `cc -lsqlite3 main.c` works for me here too. I think.

It looks like the tip of this branch doesn't actually specify the sqlite3 dependency anymore. 099e7137647e084c01dbf50b0f24766875c4834d moves the dependencies to a separate file and 68b786733401b95f15a7647f5d1cee360119d4a3 removes the import of that file, unless I'm missing something.
