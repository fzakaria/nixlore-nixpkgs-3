From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs doesn't patch files with dos newlines
Date: Sat, 23 Jul 2016 18:47:23 +0000
Message-ID: <8317.c234733809@nixpkgs.nixlore.dev>
In-Reply-To: <8317@nixpkgs.nixlore.dev>
References: <8317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8317#issuecomment-234733809
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We _could_ insert something like

```
sed -i 's/\r$//' "$f"
```

I’m not sure whether that is a valid dos→unix conversion.
