From: "shlok" <shlok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchGit does not find private git repo
Date: Fri, 14 Apr 2023 12:15:45 +0000
Message-ID: <35383.c1508414730@nixpkgs.nixlore.dev>
In-Reply-To: <35383@nixpkgs.nixlore.dev>
References: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383#issuecomment-1508414730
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
