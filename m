From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wechat
Date: Mon, 14 Dec 2026 11:36:56 +0000
Message-ID: <599986.c7697462893@nixpkgs.nixlore.dev>
In-Reply-To: <599986@nixpkgs.nixlore.dev>
References: <599986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599986#issuecomment-7697462893
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214113656.ubjq5JCWAC_8eYygaaKmUOrds-rxl78SQtc4i2Cae14@z>

I confirm getting the same hash. Looking at the definition of `wechat.src`, I see that it switches to downloading from Wayback Machine if `x-cos-hash-crc64ecma` and `x-cos-version-id` headers are updated. This time it seems that the file served in the upstream download URL is updated without properly updated headers. As a workaround, override the `netrcPhase` to force it to download from Wayback Machine:

```nix
wechat.overrideAttrs (oldAttrs: {
  src = oldAttrs.src.overrideAttrs { netrcPhase = ""; };
})
```

---

Huh? The Wayback Machine URL is also giving the same unmatching hash, but https://github.com/NixOS/nixpkgs/pull/589331#issuecomment-7058091951 succeeds. I have no clue now.
