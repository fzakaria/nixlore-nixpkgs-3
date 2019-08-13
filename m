From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Tue, 13 Aug 2019 19:01:50 +0000
Message-ID: <56067.c520965592@nixpkgs.nixlore.dev>
In-Reply-To: <56067@nixpkgs.nixlore.dev>
References: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067#issuecomment-520965592
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij OK. Still, what I suggested there above still is better than what I have now, right?

Using

```
       gssSupport =
        if stdenv.isDarwin
          then false
          # The default of `gssSupport ?` in the curl package; see #66546 for the `or`.
          else old.gssSupport or (!stdenv.hostPlatform.isWindows); 
```

would not force `gssSupport` off for Windows, instead it would use `old.gssSupport` if it had been set to `true` for Windows manually by the user.

Do you see what I mean?

The original forcing was added with the intent to be just for Darwin, so I'm trying to make it just for Darwin.
