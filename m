From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Thu, 28 Apr 2016 19:22:13 +0000
Message-ID: <14907.c215534784@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215534784
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example of a var even with a newline:
``` shell
while IFS= read -r -d '' var val; do
  echo ",,$var''"
done < <(env $'foo\nbar=blah\nxxx' env -0 | cut -d= -f1 -z)
```
prints along with others the following:
```
,,foo
bar''
```
