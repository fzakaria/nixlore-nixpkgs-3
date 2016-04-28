From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Thu, 28 Apr 2016 18:39:06 +0000
Message-ID: <14907.c215522677@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215522677
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And maybe an output of

``` bash
for e in $(set); do
  if ! [[ "$varName" =~ ^[a-zA-Z_]+[a-zA-Z0-9_]*$ ]]; then
    echo "$varName"
  fi
done
```
