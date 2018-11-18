From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libksba doesn't cross compile
Date: Sun, 18 Nov 2018 21:54:39 +0000
Message-ID: <50629.c439729221@nixpkgs.nixlore.dev>
In-Reply-To: <50629@nixpkgs.nixlore.dev>
References: <50629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50629#issuecomment-439729221
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried this, but usually you just need to get gpg-error-config in your path. You can do this by adding the following line to libksba:

```
  nativeBuildInputs = [ libgpgerror.dev ];
```
