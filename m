From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspg: 2.6.0 -> 2.6.4
Date: Sun, 29 Dec 2019 05:55:12 +0000
Message-ID: <76367.r336940803@nixpkgs.nixlore.dev>
In-Reply-To: <76367@nixpkgs.nixlore.dev>
References: <76367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76367#pullrequestreview-336940803
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and functions as expected, but did run into error regarding "-q" option:
```
[nix-shell:~/.cache/nix-review/pr-76367]$ ./results/pspg/bin/pspg -d tom -h localhost -U tom -q="SELECT * FROM ENTITY"
Query cannot be executed. The Postgres library was not available at compile time.
```
It may be a good idea to just compile it with libpq.

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
