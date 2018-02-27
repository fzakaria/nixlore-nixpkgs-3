From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Tue, 27 Feb 2018 18:53:56 +0000
Message-ID: <35886.c368986050@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-368986050
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be easier, yes 😅

So we can do `pkg-config --libs-only-L opencv` and `pkg-config --cflags-only-I opencv` and check that those directories exist. Where would this test go? Also, the name registered with `pkg-config` isn't always easy to guess, so that might be mildly tricky. Perhaps making this opt-in with an e.g.  `checkPkgConfig="opencv";` attribute could trigger it.

-------

It turns out the `sed` for opencv would have to hit this line in a cmake file,

```
set(OPENCV_PC_LIBS
  "-L\${exec_prefix}/${OPENCV_LIB_INSTALL_PATH}"
  "${_modules}"
)
```

Should I PR the addition of a patch file to do that or is `sed` okay?
