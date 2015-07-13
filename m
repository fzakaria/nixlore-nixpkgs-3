From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Huge performance regression in NixOS evaluation
Date: Mon, 13 Jul 2015 21:44:27 +0000
Message-ID: <8152.c121069562@nixpkgs.nixlore.dev>
In-Reply-To: <8152@nixpkgs.nixlore.dev>
References: <8152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8152#issuecomment-121069562
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The increase of `fst` and `snd` is related to the usage of `replaceChars`, I have a patch to reduce the number of attribute set created by `replaceChars`, which improves by creating ~9% less attribute sets:

```
- 330448 snd,
- 330142 fst,
+ 31174 snd,
+ 30868 fst,
```

I will submit this patch.
