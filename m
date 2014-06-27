From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing users.extraUsers.<user>.openssh.authorizedKeys.keys does not remove /etc/ssh/authorized_keys.d/<user>
Date: Fri, 27 Jun 2014 06:55:49 +0000
Message-ID: <2559.c47313334@nixpkgs.nixlore.dev>
In-Reply-To: <2559@nixpkgs.nixlore.dev>
References: <2559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2559#issuecomment-47313334
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added commit 865787e to actually test this in the `openssh` VM test, and on my Hydra instances this fails with OpenSSH bailing out with:

```
Authentication refused: bad ownership or modes for directory /nix/store
```

So, we need a better option than to simply symlink it to the Nix store.
