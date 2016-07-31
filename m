From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: support specifying location of public keys for ssh transport
Date: Sun, 31 Jul 2016 14:48:29 +0000
Message-ID: <4004.c236434045@nixpkgs.nixlore.dev>
In-Reply-To: <4004@nixpkgs.nixlore.dev>
References: <4004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4004#issuecomment-236434045
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I've come to the conclusion that the current behavior of `fetchgitPrivate` is the ideal behavior and requires no modification

The thing that convinced me that the current behavior is the way to go was getting a package to work with `hydra`.  The only way to securely provision a secret to a `hydra` build is via the Nix search path.

Also, the `SSH_AUTH_SOCK` argument is not necessary (and won't even work in some cases like remote builds).  Another approach is to provide an `ssh-config-file` with an `IdentityFile` line, such as this:

```
StrictHostKeyChecking No
UserKnownHostsFile /dev/null
IdentityFile /path/to/.ssh/id_rsa
```

... and then supply the path to that on the Nix path like this:

``` bash
$ nix-build example.nix -I ssh-config-file=path/to/above/config
```

So the conclusion I came to is that this issue is solved by `fetchgitPrivate` but could perhaps use better documentation on how to correctly use it in various circumstances (like local vs remote builds, `hydra`, `nixops`, etc.).
