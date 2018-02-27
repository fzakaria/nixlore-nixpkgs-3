From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Tue, 27 Feb 2018 17:23:44 +0000
Message-ID: <35886.c368957176@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-368957176
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could fix this with `sed`. Something like,

```
sed 's|set(libdir      "\${exec_prefix}/${OPENCV_LIB_INSTALL_PATH}")|set(libdir      "${OPENCV_LIB_INSTALL_PATH}")|' -i ./cmake/OpenCVGenPkgconfig.cmake
```

would fix it I think, but perhaps someone has a better idea. I think the issue is that we want libraries to have install names of their full path, but some build tooling is expecting a relative path.

If the `sed`-style fix is okay, I can open a PR with that.
