From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Tue, 03 Nov 2015 14:54:52 +0000
Message-ID: <2427.c153378331@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-153378331
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the ssh-agent stuff in fetchgitPrivate is currently non-functional (was meaning to open a ticket)

the simplest way to use it right now is the following

```
src = fetchgitPrivate {
url = "ssh://user@host/path/to/repo.git/";
sha256 = "...";
rev = "...";
}
```

and then set this before nix-build or nixos/rebuild

```
export NIX_PATH="ssh-config-file=/root/config:$NIX_PATH"
```

with these contents

```
IdentityFile /root/.ssh/id_rsa
StrictHostKeyChecking no
```

the nixbld group will need read permissions on the file, and execute on any dir above it, i don't think i've seen anything that would allow it to work over http, but you could also possibly cheat with fetchgitLocal
