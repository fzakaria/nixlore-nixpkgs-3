From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser will not launch
Date: Wed, 08 Feb 2017 18:58:25 +0000
Message-ID: <22550.c278426664@nixpkgs.nixlore.dev>
In-Reply-To: <22550@nixpkgs.nixlore.dev>
References: <22550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22550#issuecomment-278426664
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, nothing strange there; however I think I've seen this error when your environment is big -- here we make it bigger with `export` and then `exec` which triggers the error. Not sure how to measure that; what about:

```
> env | wc -m
5510
```

(mine given for comparison)?
