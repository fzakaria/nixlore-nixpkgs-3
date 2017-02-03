From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jsoncpp: update and drop old version
Date: Fri, 03 Feb 2017 15:25:05 +0000
Message-ID: <22404.c277275670@nixpkgs.nixlore.dev>
In-Reply-To: <22404@nixpkgs.nixlore.dev>
References: <22404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22404#issuecomment-277275670
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated `json_cpp` does not build on darwin. I had to add to the `preBuild` the following line to fix the build:

```
    export DYLD_LIBRARY_PATH="`pwd`/src/lib_json:$DYLD_LIBRARY_PATH"
```
