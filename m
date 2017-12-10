From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 23:29:44 +0000
Message-ID: <32551.c350590814@nixpkgs.nixlore.dev>
In-Reply-To: <32551@nixpkgs.nixlore.dev>
References: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551#issuecomment-350590814
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it seems like this target file does not exist in my container

Ah, interesting. While the container is running, the file does exist here:

```
# ls -lah /etc/systemd/system/poweroff.target
lrwxrwxrwx 1 root root 94 Jan  1  1970 /etc/systemd/system/poweroff.target -> /nix/store/cd2r3b7j655vfdnvfwci71dn4yyaxa0p-systemd-234/example/systemd/system/poweroff.target
```

Maybe `/nix/store` in the container gets unmounted too early in the shutdown sequence, before systemd has the chance to read this file?
