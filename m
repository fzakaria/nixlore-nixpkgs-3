From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Fri, 08 Dec 2023 03:34:50 +0000
Message-ID: <8567.c1846499599@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1846499599
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is using `leaveDotGit` or `deepClone` to avoid the `Server does not allow request for unadvertised object` error, you can maintain determinism adding a `postFetch` that deletes the `.git` folder:

```
src = fetchgit {
  ...
  leaveDotGit = true;
  postFetch = ''
    rm -rf $out/.git
  '';
}
```
