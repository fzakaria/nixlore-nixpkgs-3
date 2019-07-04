From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: add support for wildcards [WIP]
Date: Thu, 04 Jul 2019 20:41:30 +0000
Message-ID: <64238.c508573099@nixpkgs.nixlore.dev>
In-Reply-To: <64238@nixpkgs.nixlore.dev>
References: <64238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64238#issuecomment-508573099
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe add an `exesPrefix` argument that would escape the prefix with the globbing added to the end?

```
${(lib.concatMapStrings (x: "ln -s '${basicEnv}/bin/${x}'* $out/bin/${x};\n") exesPrefix)}
```
