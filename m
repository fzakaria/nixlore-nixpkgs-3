From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 07:51:16 +0000
Message-ID: <75435.c630649672@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-630649672
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar IIRC, GCC checks the `LIBRARY_PATH` folder. I don't know how acceptable is this solution, but adding:

```
LIBRARY_PATH = stdenv.lib.makeLibraryPath [ libpam-wrapper ];
```

Fixes this issue.
