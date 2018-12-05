From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfs-3g: enable extras
Date: Wed, 05 Dec 2018 14:02:41 +0000
Message-ID: <51514.c444495370@nixpkgs.nixlore.dev>
In-Reply-To: <51514@nixpkgs.nixlore.dev>
References: <51514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51514#issuecomment-444495370
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better use httpS for fetching the source archive as:
```shell
> http -h http://tuxera.com/opensource/ntfs-3g_ntfsprogs-2017.3.23.tgz
HTTP/1.1 301 Moved Permanently
[...]
Location: https://www.tuxera.com/opensource/ntfs-3g_ntfsprogs-2017.3.23.tgz
```

Regarding closure size:
```ini
# Default derivation without extras
$ nix path-info -sS /nix/store/x6gc02cw99gkgha421c21dv139ac8w5l-ntfs3g-2017.3.23
/nix/store/x6gc02cw99gkgha421c21dv139ac8w5l-ntfs3g-2017.3.23        1320432        67947640

# New derivation with extras
$ nix path-info -sS /nix/store/334ih80dd0ijj4a8vcg09l2hhb5fkgx2-ntfs3g-2017.3.23
/nix/store/334ih80dd0ijj4a8vcg09l2hhb5fkgx2-ntfs3g-2017.3.23        1689952        68317160
```
