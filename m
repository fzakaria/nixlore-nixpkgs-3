From: "fosskers" <fosskers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 24 May 2019 13:24:04 +0000
Message-ID: <43795.c495626307@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-495626307
X-GitHub-Login: fosskers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this to build Aura, and I'm getting the following near the end of the build:
```
patching sources
Replace Cabal file with edited version from mirror://hackage/servant-client-core-0.16/revision/1.cabal.
applying patch /nix/store/9p5ps7vk03y8hkplaj3xfx1spksfijmr-servant-client-core-streamBody.patch
can't find file to patch at input line 5
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|diff --git a/src/Servant/Client/Core/Internal/HasClient.hs b/src/Servant/Client/Core/Internal/HasClient.hs
|index 712007006..6be92ec6d 100644
|--- a/src/Servant/Client/Core/Internal/HasClient.hs
|+++ b/src/Servant/Client/Core/Internal/HasClient.hs
--------------------------
File to patch: 
Skip this patch? [y] 
Skipping patch.
4 out of 4 hunks ignored
builder for '/nix/store/8hddf1wvafir8rq4221zijjw8jw0wvc0-servant-client-core-0.16.drv' failed with exit code 1
```
It doesn't seem to give me the option to _not_ skip the patch. Have you ever seen this before?

I'm using `hackageSnapshot = "2019-05-23T00:00:00Z";`.
