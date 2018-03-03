From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Sat, 03 Mar 2018 10:51:51 +0000
Message-ID: <36229.c370138378@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370138378
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I want to make sure I understand correctly.
For example is this ok?
```
{ x11Support ? stdenv.isLinux, mesa }:

assert x11Support -> libX11.meta.available && libXext.meta.available [...];

[...]
buildInputs = [...] ++ optionals x11Support [ libX11 libXext mesa libXxf86vm ];
```
