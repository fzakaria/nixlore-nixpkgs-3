From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse: allow user configuration of fuse.conf
Date: Sun, 30 Dec 2018 19:47:39 +0000
Message-ID: <53074.c450582403@nixpkgs.nixlore.dev>
In-Reply-To: <53074@nixpkgs.nixlore.dev>
References: <53074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53074#issuecomment-450582403
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not sure. I don't have an /etc/fuse.conf.

```console
sean@akita ~> fuse-overlayfs -o lowerdir=/lower -o upperdir=/upper -o workdir=/work /merged
UID=unchanged
GID=unchanged
UPPERDIR=/upper
WORKDIR=/work
LOWERDIR=/lower
MOUNTPOINT=/merged
fusermount3: option allow_other only allowed if 'user_allow_other' is set in /nix/store/mg0gkrvxyl640abb4v961b8ggrzn4vaq-fuse-3.2.6/etc/fuse.conf
fuse-overlayfs: cannot mount: Operation not permitted
```

It would be nice to find out where this fuse.conf is coming from.

```
       allow_other
              This option overrides the security measure restricting  file  access  to  the  user
              mounting the filesystem.  So all users (including root) can access the files.  This
              option is by default only allowed to root, but this restriction can be removed with
              a configuration option described in the previous section.
```

This could be debated but my thought is that most fuse mounts are done within a directory that restricts read access to the mounting user (namely the user's home directory).
