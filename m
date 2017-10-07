From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Sat, 07 Oct 2017 23:48:12 +0000
Message-ID: <30166.c334973123@nixpkgs.nixlore.dev>
In-Reply-To: <30166@nixpkgs.nixlore.dev>
References: <30166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30166#issuecomment-334973123
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix these pointers are helpful, thanks. I just [tried](https://github.com/NixOS/nixpkgs/pull/30166/commits/afe062665d581aca223e2b79f02de15d38c8d084) setting `STATIC_ROOT` and calling 
`django-admin.py collectstatic` but I have no luck so far getting static files to serve. 

Ideally we don't need to call `collectstatic` since we're serving a single django app. Ideally we serve the static files directly from the nix store by setting 
`STATIC_ROOT = '${pkgs.python27Packages.graphite_web}/webapp/content'`.
