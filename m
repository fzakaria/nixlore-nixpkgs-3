From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Thu, 28 Apr 2016 19:37:00 +0000
Message-ID: <14907.c215538673@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215538673
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A small test yields the correct values even with newlines:
```
foo() { for i in "$@"; do echo ">$i<"; done; }
args=()
while IFS= read -r -d '' varname; do
  args+=("--subst-var" "$varname")
done < <(env $'foo\nbar=bar\nfoo' env -0 | cut -d= -f1 -z)
foo "${args[@]}"
```
