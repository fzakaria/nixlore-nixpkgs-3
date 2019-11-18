From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dante: client not built with preloading support.
Date: Mon, 18 Nov 2019 23:48:53 +0000
Message-ID: <73697.c555264277@nixpkgs.nixlore.dev>
In-Reply-To: <73697@nixpkgs.nixlore.dev>
References: <73697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73697#issuecomment-555264277
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's caused by the same breakage I mentioned [here](https://github.com/NixOS/nixpkgs/pull/68418#discussion_r343625853). I've set a reminder to PR a fix for it once I'm home tonight, but here's the fix in overlay format if you like:
```nix
(self: super: {
  dante = super.dante.overrideAttrs(oa: {
    configureFlags = if !super.stdenv.isDarwin
      then [ "--with-libc=libc.so.6" ]
      else [ "--with-libc=libc${super.stdenv.targetPlatform.extensions.sharedLibrary}" ];
  });
})
```
