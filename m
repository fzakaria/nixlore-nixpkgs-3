From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsocks: fixes
Date: Mon, 20 Oct 2014 02:24:34 +0000
Message-ID: <4565.c59676826@nixpkgs.nixlore.dev>
In-Reply-To: <4565@nixpkgs.nixlore.dev>
References: <4565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4565#issuecomment-59676826
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo, @Phreedom, it looks like there is still one small problem with this.

Before applying this patch, there is a line in bin/tsocks that looks like this:

```
export LD_PRELOAD=`echo -n $LD_PRELOAD | sed 's/\/usr\/lib\/libtsocks.so \?//'`
```

With this patch applied, the line becomes this:

```
export LD_PRELOAD=`echo -n $LD_PRELOAD | sed 's/\/nix/store/7yv10z1vkjiaar8xvmq015gk34g55w2s-tsocks-1.8beta5\/lib\/libtsocks.so \?//'`
```

You can see that the slashes in `...nix/store/7yv10...` are not escaped.

One potential solution would be to patch this line so that it looks like this:

```
export LD_PRELOAD=`echo -n $LD_PRELOAD | sed 's#/usr/lib/libtsocks.so \?##'`
```

Then you could just use the `substituteInPlace` like normal.
