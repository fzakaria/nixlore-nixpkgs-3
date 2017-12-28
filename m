From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flink: 1.3.2 -> 1.4.0
Date: Thu, 28 Dec 2017 19:00:10 +0000
Message-ID: <33143.c354338218@nixpkgs.nixlore.dev>
In-Reply-To: <33143@nixpkgs.nixlore.dev>
References: <33143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33143#issuecomment-354338218
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/p3i9axyy2qwhf59v9jscnk760xx3dc0j-flink-1.4.0/opt/flink/bin/flink-console.sh

It should be in `/bin`, not `/opt/flink/bin`, fixing just that is OK. Ideally `.sh` should be additionally stripped, but that may be not as trivial (might require fixing scripts), you might want to try:

```
for f in $(find . -name \*.sh); do
  mv $f $(dirname $f)/$(basename $f .sh)
done
```
