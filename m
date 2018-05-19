From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get ghcjs-ng building on macos
Date: Sat, 19 May 2018 20:46:10 +0000
Message-ID: <40788.c390431569@nixpkgs.nixlore.dev>
In-Reply-To: <40788@nixpkgs.nixlore.dev>
References: <40788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40788#issuecomment-390431569
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was able to get it to *start* building by adding this to the buildInputs:

```
      (writeScriptBin "gcc" ''
        #!${stdenv.shell}
        exec ${stdenv.cc}/bin/cc "$@"
      '')
```

but I don't think that's the right solution...
