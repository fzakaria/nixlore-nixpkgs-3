From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Thu, 28 Jul 2016 17:14:34 +0000
Message-ID: <13566.c235961823@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-235961823
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @kamilchm, I updated the PR to use new go2nix generated `default.nix` and `deps.json`.

I can't build it though:

```
stripping (with flags -S) in /nix/store/wca3v40cfbrman7xxnmaww7i925ha6qy-go1.6-gogs-20160728-ad7ea88-bin/bin
strip: can't process non-object and non-archive file: /nix/store/wca3v40cfbrman7xxnmaww7i925ha6qy-go1.6-gogs-20160728-ad7ea88-bin/bin/gogs
patching script interpreter paths in /nix/store/wca3v40cfbrman7xxnmaww7i925ha6qy-go1.6-gogs-20160728-ad7ea88-bin
cycle detected in the references of ‘/nix/store/3kqbi3as85hshj1kxifhqsdmlprqnad7-go1.6-gogs-20160728-ad7ea88’
error: build of ‘/nix/store/hhr8wdwfyxiz2ccwny9jbalg4gqwwvxw-go1.6-gogs-20160728-ad7ea88.drv’ failed
```

Maybe something doesn't like the fact that because of `wrapProgram`, the Gogs wrapper shell script references the Gogs package to actually access the binary?
