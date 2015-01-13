From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Tue, 13 Jan 2015 09:56:03 +0000
Message-ID: <5714.c69720412@nixpkgs.nixlore.dev>
In-Reply-To: <5714@nixpkgs.nixlore.dev>
References: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714#issuecomment-69720412
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, files in store are made read-only after they are finished, so after that we aren't allowed to overwrite them anyway. However, I suspect we often make _copies_ of such files (e.g. in `makeSetupHook`), which causes the same problem. I didn't realize `substituteInPlace` was supposed to work on read-only files.

It should be fixable easier (and without a temporary); I imagine something like this amended PR:

``` bash
  chmod -f +w "$output" || true
  printf "%s" "$content" > "$output"
```

Messing with permissions during the build seems safe, as the output gets normalized permissions anyway.
