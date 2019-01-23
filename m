From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 2019-01-12
Date: Wed, 23 Jan 2019 16:51:31 +0000
Message-ID: <53840.c456878583@nixpkgs.nixlore.dev>
In-Reply-To: <53840@nixpkgs.nixlore.dev>
References: <53840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53840#issuecomment-456878583
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux you could try dropping yourself into a nix shell with the network namespace unshared:
```
sudo unshare --user --net -- nix-shell -A bazel /path/to/nixpkgs
```
<s>Attention, you are `root` inside that shell. If it needs to download dependencies, first go into the shell once without unsharing.</s> `--user` makes it a user namespace.
