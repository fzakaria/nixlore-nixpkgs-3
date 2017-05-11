From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Thu, 11 May 2017 00:35:07 +0000
Message-ID: <25620.c300649991@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-300649991
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, easy.

https://github.com/gluster/glusterfs/blob/ff5e91a60887d22934fcb5f8a15dd36019d6e09a/extras/cliutils/cliutils.py#L34-L35

```
    cmd = ["gluster", "system::", "uuid", "get", "--xml"]
    rc, out, err = execute(cmd)
```

`gluster` is not on the `PATH`.

But it is in the PATH of my shell. That makes the difference.
