From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sat, 14 Jul 2018 13:31:01 +0000
Message-ID: <43369.c405023950@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-405023950
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I don't understand `sort` right.

@angerman This is because of the primitive post-processing that I'm doing to get of the package IDs as mentioned above, simply removing everything before the first underscore.

That turns e.g.
```
allocBlock_lock
allocBlockOnNode_lock
allocGroup
allocGroup_lock
```
into
```
lock
lock
allocGroup
lock
```
---

> Also, your `pkgsMusl` managed to drop `Data.Aeson` completely from binary (according to the symbols). It would be quite interesting to see where that went and how we figured out we don't need it.

The scotty app (`Main.hs`) doesn't use any JSON functionality.

So I suspect that it's because I don't use any `scotty` function that eventually calls an `aeson` function.

If I use this diff:
```diff
 main = scotty 3000 $ do
     get "/:word" $ do
-        beam <- param "word"
+        beam <- jsonData
         html $ mconcat ["<h1>Scotty, ", beam, " me up!</h1>"]
```
then I get some aeson functions, but still only those that are actually needed (131 in this case):
[blank-me-up-aeson-symbols-for-jsonData.txt](https://github.com/NixOS/nixpkgs/files/2194954/blank-me-up-aeson-symbols-for-jsonData.txt)

---

> Your stack builds I assume are non-muslc? You might want to do a symbol comparison with those as well

That is true but to get `stack` musl builds working, I have to build e.g. on Alpine, where the latest ghc and stack currently seem to have [problems](https://github.com/commercialhaskell/stack/issues/2387#issuecomment-400992967).
