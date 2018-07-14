From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dontStrip has no effect on Haskell packages
Date: Sat, 14 Jul 2018 01:05:46 +0000
Message-ID: <43506.c404987563@nixpkgs.nixlore.dev>
In-Reply-To: <43506@nixpkgs.nixlore.dev>
References: <43506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43506#issuecomment-404987563
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have checked that at the time `postInstall` runs,

```
          ${pkgs.file}/bin/file dist/build/hello/hello
```

shows as `not stripped` but

```
          ${pkgs.file}/bin/file $out/bin/hello
```

shows as `stripped`.
