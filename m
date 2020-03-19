From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvipng extremely slow
Date: Thu, 19 Mar 2020 16:36:21 +0000
Message-ID: <82923.c601282294@nixpkgs.nixlore.dev>
In-Reply-To: <82923@nixpkgs.nixlore.dev>
References: <82923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82923#issuecomment-601282294
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From eyeballing the stdout of the `dvipng` command, it seems a lot of time is spent on `mktexpk`:

```
kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmr12
mktexpk: /home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmr12.400pk already exists.

kpathsea: Running mktexpk --mfmode cx --bdpi 300 --mag 1+100/300 --dpi 400 cmmi12
mktexpk: /home/jethro/.texlive2019/texmf-var/fonts/pk/cx/public/cm/cmmi12.400pk already exists.
```

I'm not sure how to proceed further with the diagnosis.
