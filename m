From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Tue, 13 Aug 2019 00:49:28 +0000
Message-ID: <56067.c520647058@nixpkgs.nixlore.dev>
In-Reply-To: <56067@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520647058
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I think `old.gssSupport` by itself without `or` is correct, because defaulted bool arguments are missing from `old`: https://github.com/NixOS/nixpkgs/issues/66546

Regarding what you said, so you mean that I should change my fix from #66506 from

```
       gssSupport =
        if stdenv.isDarwin || stdenv.hostPlatform.isWindows
          then false
          else old.gssSupport or true; # `? true` is the default
```

to

```
       gssSupport =
        if stdenv.isDarwin
          then false
          # The default of `gssSupport ?` in the curl package; see #66546 for the `or`.
          else old.gssSupport or (!stdenv.hostPlatform.isWindows); 
```

Is that correct?
