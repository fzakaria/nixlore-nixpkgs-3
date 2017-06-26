From: "rubenmoor" <rubenmoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 26 Jun 2017 14:12:11 +0000
Message-ID: <24711.c311070981@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-311070981
X-GitHub-Login: rubenmoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. I have a laptop, XMG P507-VE with Intel Core i7-6700HQ and these GPUs

Intel HD Graphics 530
NVIDIA Geforce GTX 1060

I tried several combinations:

```
"nvidia"
"nvidia", "intel"
"intel"
"vesa"
nothing (I guess the default is something like vesa or intel)
```

and I get

```
(EE) Screen(s) found, but none have a usuable configuration.
(EE)
Fatal server error:
(EE) no screens found(EE)
```

Following the error message, I could try and declare a screen configuration manually. (Of course I would have to work out something that fits my screen first) Supposedly, if everything works, the screen configuration can be detected automatically. So is a manual declaration for the screen config for xorg a good idea at all?
