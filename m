From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to extract maintainers
Date: Mon, 16 Dec 2019 19:36:27 +0000
Message-ID: <75662.c566209940@nixpkgs.nixlore.dev>
In-Reply-To: <75662@nixpkgs.nixlore.dev>
References: <75662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75662#issuecomment-566209940
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must be Nix issue. JSON format works. You may open this issue in Nix repo.
```
$ nix-env -q pv --json | jq -r .[].meta.maintainers[].email
jascha@geerds.org
```
