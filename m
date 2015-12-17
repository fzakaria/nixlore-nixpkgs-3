From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: 18.0 -> 18.2
Date: Thu, 17 Dec 2015 09:50:36 +0000
Message-ID: <11771.c165402429@nixpkgs.nixlore.dev>
In-Reply-To: <11771@nixpkgs.nixlore.dev>
References: <11771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11771#issuecomment-165402429
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie something like this:
```
$ nix-instantiate --find-file nixpkgs
/nix/store/00qrfml0jvhg52asi1ilkn33sjanl5ac-nixpkgs-16.03pre71923.3087ef3/nixpkgs
$ cd nixpkgs
$ git checkout 3087ef3 # my nixpkgs-unstable reference
$ hub fetch ericsagnes update/erlang # fetch this pull request branch using (https://hub.github.com/)
$ git log ericsagnes/update/erlang
commit b67ac40a8230e2e16ed66f5bb01f0e3f94b2780a
Author: Eric Sagnes <eric.sagnes@gmail.com>
Date:   Thu Dec 17 09:01:49 2015 +0900

    erlangR18: 18.0 -> 18.2
$ git cherry-pick --no-commit b67ac40a8230e2e16ed66f5bb01f0e3f94b2780a
$ now-review wip
```
