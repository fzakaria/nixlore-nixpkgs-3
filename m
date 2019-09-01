From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please create a "fetchgitee"
Date: Sun, 01 Sep 2019 12:16:14 +0000
Message-ID: <67883.c526914035@nixpkgs.nixlore.dev>
In-Reply-To: <67883@nixpkgs.nixlore.dev>
References: <67883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67883#issuecomment-526914035
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try if you can use fetchFromGitHub. Gitee (of which I have never heard) looks pretty similar to gitea (which I use).
Gitea is compatible with fetchFromGitHub, so it might also work for you. The expression I use in my overlay is:
```nix
{
  fetchFromGitea = { ... }@args: super.fetchFromGitHub ({ githubBase = "git.example.com"; } // args);
}
```
