From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: "No user exists for uid"
Date: Sat, 21 Dec 2019 13:39:00 +0000
Message-ID: <31762.c568181822@nixpkgs.nixlore.dev>
In-Reply-To: <31762@nixpkgs.nixlore.dev>
References: <31762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31762#issuecomment-568181822
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing this on Nixos 19.09 with something like:
```
{
  nixpkgs ? import <nixpkgs> {}
}:(import (nixpkgs.pkgs.fetchgitPrivate {
        url = "ssh://git@gitlab.com/trycatchchris/blog.git";
        rev = "4d127272689a5bc172e82529132b91e5943bb16f";
        sha256 = "04dqda1rdf18fv037vi2vw4apx9zgwdr29rz0gmrw8amgvycdz6v";
      }) {})
```
Though it worked the other day?
