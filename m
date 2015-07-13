From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Mon, 13 Jul 2015 21:28:55 +0000
Message-ID: <8152.c121064990@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-121064990
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing the same with attribute names leads to some extensive uses of `name` and `version`, which suggests that we are either building a lot more packages which were either not listed before or not present, and there is also a lot of `fst` and `snd` attributes which suggests that we might using `zipLists`.

```
 102335 name,                                                 |  795556 name,
  93775 value,                                                |  661218 version,
  66819 type,                                                 |  330448 snd,
  63821 options,                                              |  330142 fst,
  49993 _type,                                                |  163887 value,
  49523 all,                                                  |   86742 file,
  49268 out,                                                  |   79526 type,
  45726 declarations,                                         |   74841 options,
  45275 file,                                                 |   60604 all,
  42792 buildInputs,                                          |   60423 out,
  40376 builder,                                              |   56711 _type,
  38100 loc,                                                  |   52974 declarations,
```
