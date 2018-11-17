From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add tag argument
Date: Sat, 17 Nov 2018 15:12:47 +0000
Message-ID: <50492.c439624191@nixpkgs.nixlore.dev>
In-Reply-To: <50492@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492#issuecomment-439624191
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the argument to `fetchFromGit{Hub,Lab}`.

Needed to escape the `rev` in `fetchFromGitLab` to avoid errors like:

building '/nix/store/cxfkh2lgfbhhpgcphsh8wkn2j25y50hn-source.drv'...

```
trying https://gitlab.gnome.org/api/v4/projects/gnumdk%2Flollypop-portal/repository/archive.tar.gz?sha=refs/tags/0.9.7
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 15537  100 15537    0     0  15011      0  0:00:01  0:00:01 --:--:-- 15011
unpacking source archive /build/0.9.7
do not know how to unpack source archive /build/0.9.7
builder for '/nix/store/cxfkh2lgfbhhpgcphsh8wkn2j25y50hn-source.drv' failed with exit code 1
```

Also I am not sure about what should the `rev` introduced with https://github.com/NixOS/nixpkgs/pull/9273 and https://github.com/NixOS/nixpkgs/pull/15139 be. I used `refs/tags/${tag}` for now.
