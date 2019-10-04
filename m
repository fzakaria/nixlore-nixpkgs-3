From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update Python packages psycopg2, sqlparse, and pgcli
Date: Fri, 04 Oct 2019 06:19:50 +0000
Message-ID: <70257.c538256523@nixpkgs.nixlore.dev>
In-Reply-To: <70257@nixpkgs.nixlore.dev>
References: <70257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70257#issuecomment-538256523
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please add
```
  postPatch = ''
    substituteInPlace setup.py \
      --replace "psycopg2 >= 2.7.4,<2.8" "psycopg2"
  '';
```
to pgcli/default.nix :)
