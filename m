From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Sun, 08 May 2016 15:05:01 +0000
Message-ID: <14907.c217725575@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-217725575
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: A very ugly way of handling this would be to use something like:
``` bash
varNames="$(mktemp)"
env -0 | cut ... > "$varNames"
while IFS= read -r -d '' varName; do
    ...
done < "$varNames"
rm -f "$varNames"
...
```
