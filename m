From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix60.*: Add `lib.warn`
Date: Tue, 24 Nov 2026 13:45:11 +0000
Message-ID: <591252.c7133284456@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252#issuecomment-7133284456
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124134511.xe15cAlKlVdhXKuT2Pt-poy3ISgDvxAO9pBwIXcwwow@z>

Alright. That means that this PR can be closed, right? I can reopen it in February, with unstable PR that contains:
`pkgs/top-level/all-packages.nix`:
```
- zabbix60 = recurseIntoAttrs (zabbixFor "v60");
+ zabbix60 = throw "Zabbix 6.0 is EOL since February Xth, 2027"
```
And a 26.11 PR that contains:
`pkgs/servers/monitoring/zabbix/[relevant files].nix`:
```
+ meta.problems.deprecated = lib.versions.major version == "6"
```
Do I understand you right?
