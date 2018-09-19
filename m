From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind builtin not found when running tmux in nix-shell
Date: Wed, 19 Sep 2018 01:00:28 +0000
Message-ID: <46876.c422609908@nixpkgs.nixlore.dev>
In-Reply-To: <46876@nixpkgs.nixlore.dev>
References: <46876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46876#issuecomment-422609908
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `bashInteractive` can solve this. 

```
[wizzup@ ~]$ nix-shell -p hello bashInteractive --run 'tmux'
[wizzup@ ~]$ nix-shell -p hello bashInteractive --command 'tmux'
```
Should I close this issue? It it expected behavior?

Also how to override this so every `nix-shell` I use will use `bashInteractive`?
I don't want to modify all of my `shell.nix`
