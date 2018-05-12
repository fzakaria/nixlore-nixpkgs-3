From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 0.68.1 -> 0.69.0
Date: Sat, 12 May 2018 02:27:45 +0000
Message-ID: <40375.c388523783@nixpkgs.nixlore.dev>
In-Reply-To: <40375@nixpkgs.nixlore.dev>
References: <40375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40375#issuecomment-388523783
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shuts up colorlog:

```
      colorlog = super.colorlog.overridePythonAttrs (oldAttrs: rec {
        version = "3.1.4";
        src = oldAttrs.src.override {
          inherit version;
          sha256 = "17bpp68w8fhr5az1382qh5r7m14myds414g4zbq3fzspr4wbd3a1";
        };
      });
```
