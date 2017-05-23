From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of "darwin.usr-include"
Date: Tue, 23 May 2017 02:36:40 +0000
Message-ID: <26010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26010
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"darwin.usr-include" is a weird hack I had to do to get GCC to build on MacOS without Xcode. All it does is take some headers from ```libc``` and ```CoreFoundation``` and lays them out in the type of directory structure that GCC expects to be in the /usr/include directory. There's got to be a way to get GCC to recognize a CoreFoundation in a different location?

So GCC is passed in this:

```
" --with-native-system-header-dir=${darwin.usr-include}"
```

and darwin.usr-include just does this:

```
mkdir -p $out
cd $out
ln -sf ${stdenv.libc}/include/* .
mkdir CoreFoundation
ln -sf ${darwin.CF}/Library/Frameworks/CoreFoundation.framework/Headers/* CoreFoundation
```

/cc @Ericson2314 @Lnl7 @copumpkin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26010
