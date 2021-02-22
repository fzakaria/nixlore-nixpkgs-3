From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Question] How to enable a service from a different channel
Date: Mon, 22 Feb 2021 23:50:55 +0000
Message-ID: <41212.c783762400@nixpkgs.nixlore.dev>
In-Reply-To: <41212@nixpkgs.nixlore.dev>
References: <41212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41212#issuecomment-783762400
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that you're importing (and configuring) nixpkgs itself—that is, `${pr_114024}/default.nix` in the let clause, then trying to use the imported nixpkgs—not just its path—to build the path to the steam module. It should work if you change the let clause to just
```
  pr_114024 = builtins.fetchTarball {
    name = "nixos-pr_114024";
    url = "https://api.github.com/repos/LuigiPiucco/nixpkgs/tarball/pressure-vessel";
    sha256 = "1l2x6ybq2l1h5nmwx4q654wx32d40fdlfaiw18awx93hmmz98s02";
  };
```
