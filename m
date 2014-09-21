From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update/Improve ati_unfree.
Date: Sun, 21 Sep 2014 13:53:53 +0000
Message-ID: <4185.c56299391@nixpkgs.nixlore.dev>
In-Reply-To: <4185@nixpkgs.nixlore.dev>
References: <4185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4185#issuecomment-56299391
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure you restart X after updating.

Can you run:

```
grep -ir opengl-driver /run/opengl-driver/lib/
```

You should get

```
Binary file /run/opengl-driver/lib/dri/fglrx_dri.so matches
Binary file /run/opengl-driver/lib/fglrx-libGL.so.1.2 matches
Binary file /run/opengl-driver/lib/xorg/modules/glesx.so matches
Binary file /run/opengl-driver/lib/xorg/modules/extensions/fglrx/fglrx-libglx.so matches
Binary file /run/opengl-driver/lib/fglrx_dri.so matches
```

If not then something is going wrong with the binary patching, otherwise something stranger is happening.
