From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonsLang: 3.6 -> 3.8.1
Date: Mon, 15 Jul 2019 07:00:17 +0000
Message-ID: <64769.r261652628@nixpkgs.nixlore.dev>
In-Reply-To: <64769@nixpkgs.nixlore.dev>
References: <64769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64769#pullrequestreview-261652628
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`$ nix-review pr 64769` passes on NixOS
diff LGTM
idk how to test jar files *shrug* :)

according to ripgrep, no java packages are using this directly, but rather pinned versions of it for stuff like junit. Can't break anything if nothing is using it :)

```
[23:58:57] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ rg commonsLang | grep -v commonsLang_ | grep -v commonsLang3_3
pkgs/top-level/all-packages.nix:  commonsLang = callPackage ../development/libraries/java/commons/lang { };
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
