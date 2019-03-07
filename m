From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.09] X-Server fails to start since latest update
Date: Thu, 07 Mar 2019 17:34:31 +0000
Message-ID: <56904.c470621201@nixpkgs.nixlore.dev>
In-Reply-To: <56904@nixpkgs.nixlore.dev>
References: <56904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56904#issuecomment-470621201
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(The following might be completely false. Take a big grain of salt **NOW**):

So what I see in the diff (`git diff --name-only`) is that there are changes in `drivers/gpu`. All other stuff (like `security` or `arch`) seem to be not relevant here from my understanding.

If we take that as a starting point, we're down to 2 (**two**) patches that changed the kernel in `drivers/gpu` between 4.14.102 and 4.14.104:

```
6964c1d5062d drm/i915/fbdev: Actually configure untiled displays
170c71065fec drm/meson: add missing of_node_put
```

But the commit messages and the code do not help (at least me).
