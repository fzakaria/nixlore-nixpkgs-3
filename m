From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql and mariadb are bloated, probably due to static linking
Date: Sat, 03 Oct 2015 09:25:19 +0000
Message-ID: <172.c145230492@nixpkgs.nixlore.dev>
In-Reply-To: <172@nixpkgs.nixlore.dev>
References: <172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172#issuecomment-145230492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the actual issue:

```
143M    /nix/store/q9x4gy1k1xwyr5w3xm8cwy0vi9pkgsrh-mysql-5.5.45
```

After deleting `lib/*.a` in f7d52106:

```
120M    /nix/store/yky32ik5y42k5ra991wgkiymdvl9hgrc-mysql-5.5.45
```

That doesn't look too bloated to me in comparison, and `mysql55` isn't in default closures anyway (anymore).
