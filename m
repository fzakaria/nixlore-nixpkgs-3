From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Tue, 20 Nov 2018 23:09:07 +0000
Message-ID: <50802.c440461819@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-440461819
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example you mentioned can be added via:

```bash
cachedDependencies+=( 
  $(find "$out/libexec/android-sdk/emulator/lib64" \
    \! -type d \( -name '*.so' -o -name '*.so.*' \))
)
```

That's a lot of churn, so that's why I mentioned factoring this out into a dedicated function, but this *should* work (haven't tested it though).
