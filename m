From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Sun, 07 Jul 2019 08:34:30 +0000
Message-ID: <64238.c508981694@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-508981694
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is also an issue if the prefix matches multiple results. It might be best to use something like this;
```sh
set -o nullglob
${(lib.concatMapStrings (x: "for file in '${basicEnv}/bin/${x}'* ; do ln -s "$file" "$out/bin/$(basename "$file")"; done;\n") exesPrefix)}
```
