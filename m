From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: 0.7.8 -> 0.8
Date: Sun, 12 Jul 2015 19:00:00 +0000
Message-ID: <8780.c120754290@nixpkgs.nixlore.dev>
In-Reply-To: <8780@nixpkgs.nixlore.dev>
References: <8780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8780#issuecomment-120754290
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an existing ~/.vifm/ directory. When I run this new version, it seems to auto-run a "vifmrc-converter", but whatever I answer it ends up with error:

```
$ ./result/bin/vifm
Usage: vifmrc-converter 0|1|2 [vifmrc_file vifminfo_file]

1 means comment commands in vifmrc and put more things to vifminfo
2 means convert colorscheme file only
Press return ...

Problems with running vifmrc-converter

$ ./result/bin/vifm
Usage: vifmrc-converter 0|1|2 [vifmrc_file vifminfo_file]

1 means comment commands in vifmrc and put more things to vifminfo
2 means convert colorscheme file only
Press return ...
1
Problems with running vifmrc-converter

$ ./result/bin/vifm
Usage: vifmrc-converter 0|1|2 [vifmrc_file vifminfo_file]

1 means comment commands in vifmrc and put more things to vifminfo
2 means convert colorscheme file only
Press return ...
2
Problems with running vifmrc-converter
```

I moved ~/.vifm/ to ~/.vifm.backup (I never customized anything) and now it seems to work. Don't know if this seemingly buggy vifmrc-converter behaviour is specific to nixpkgs or not.
