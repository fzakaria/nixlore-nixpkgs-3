From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Tue, 18 Feb 2014 16:55:00 +0000
Message-ID: <1187.c35405745@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-35405745
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed a minor bugfix, sorry... In file `pkgs/development/compilers/jdk/jdk7-linux.nix`:

```
     74       ${paxmark "m" "$file"}
     75       # On x86 for heap sizes over 700MB disable SEGMEXEC and PAGEEXEC as well.
     76       ${stdenv.lib.optional stdenv.isi686 (paxmark "sp" "$file")}
```

I changed line 76 to:

```
     76       ${stdenv.lib.optional stdenv.isi686 (paxmark "msp" "$file")}
```

Because paxmark is not accumulative, it's idempotent...
