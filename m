From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Fri, 14 Apr 2023 12:16:44 +0000
Message-ID: <4004.c1508415721@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-1508415721
X-GitHub-Login: shlok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `fetchGit` currently (Nix 2.13.3) works fine for grabbing private repositories. Here is a working example:

```
builtins.fetchGit {
  url = "git@github.com:user/repo.git";
  rev = "your commit hash";
}
```
