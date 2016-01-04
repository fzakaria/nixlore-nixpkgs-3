From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ati-drivers : Fix some paths in ati_unfree
Date: Mon, 04 Jan 2016 14:58:34 +0000
Message-ID: <12089.c168699115@nixpkgs.nixlore.dev>
In-Reply-To: <12089@nixpkgs.nixlore.dev>
References: <12089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12089#issuecomment-168699115
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You closed this, but I suppose I should still chime in.

This does seem cleaner so far than what I have at #11817, but it doesn't solve #11740 at all.

```
# LIBGL_DEBUG=verbose glxinfo
name of display: :0.0
libGL: AtiGetClientDriverName: 15.20.3 fglrx (screen 0)
libGL error: OpenDriver: failed to open /usr/X11R6/lib64/modules/dri/fglrx_dri.so, error[/usr/X11R6/lib64/modules/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
libGL error: OpenDriver: failed to open /usr/lib64/dri/fglrx_dri.so, error[/usr/lib64/dri/fglrx_dri.so: cannot open shared object file: No such file or directory]
...
```

`fglrxinfo` seems to work, although I'm not sure whether that indicated a problem for me in the first place.
