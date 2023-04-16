From: "woile" <woile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Sun, 16 Apr 2023 10:03:34 +0000
Message-ID: <55807.c1510258495@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-1510258495
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of using `allow_others`?

```
fileSystems."/drives/Windows" =
  {
    device = "/dev/disk/by-uuid/0C2C937A2C935E10";
    options = [ 
        "allow_other"  # for non-root access
    ];
  };
```

This is recommended when mounting a [sshfs](https://nixos.org/manual/nixos/stable/#sec-sshfs-non-interactive) partition in the docs, would it make sense to recommend this when you want any user to have access to the FS in the same machine?

We also have the case of specifying just `options = [ "uid=1000" "gid=1000" "dmask=007" "fmask=117" ];` for a single user to be the owner.

I wouldn't mind submitting a PR updating the docs if we have clear recommendations.

---

Going back to the previous comment:

> Did you add your user to the "storage" group?

That one didn't work for me, it's not even listed in the group list:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix#L366

There's also a `disk` user, which I assigned to my user, but it didn't work.
