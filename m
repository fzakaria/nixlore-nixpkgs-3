From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: disallow sub in requireFile
Date: Mon, 12 Sep 2022 09:59:26 +0000
Message-ID: <42637.c1243500338@nixpkgs.nixlore.dev>
In-Reply-To: <42637@nixpkgs.nixlore.dev>
References: <42637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42637#issuecomment-1243500338
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the same fashion as @eadwu in https://github.com/eadwu/nixos-configuration/commit/953304c1132591c642ec3990a97d95af0adb5842 I disabled this "feature" with an overlay

```
final: prev: { 
  requireFile = args: (prev.requireFile args).overrideAttrs (_: { allowSubstitutes = true; });
})
```

I question the need for `allowSubstitutes = false;` here. Surely, if the file cannot and should not be downloaded automatically, it should never land in binary caches. I would argue that this setup creates confusion above anything else. Because when the path is in the cache, it can still be substituted with `nix-store --realise /the/path` anyway. AFAIK, we have no way to prevent anyone from downloading a file from a binary cache, we just have to ensure that it is no sent there at all.
