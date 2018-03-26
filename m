From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vagrant: broken due incorrect bundler version
Date: Mon, 26 Mar 2018 14:00:31 +0000
Message-ID: <36880.c376175974@nixpkgs.nixlore.dev>
In-Reply-To: <36880@nixpkgs.nixlore.dev>
References: <36880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36880#issuecomment-376175974
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overwriting the ffi gem the same way the bundler gem was done:
```
   (import <nixpkgs> {
      overlays = [
        (self: super: {
          bundler = super.bundler.overrideAttrs (old: {
            name = "bundler-1.16.1";
            src = super.fetchurl {
              url = "https://rubygems.org/gems/bundler-1.16.1.gem";
              sha256 = "1s2nq4qnffxg3kwrk7cnwxcvfihlhxm9absl2l6d3qckf3sy1f22";
            };
          });
          ffi = super.ffi.overrideAttrs (old: {
            name = "ffi-1.9.23";
            src = super.fetchurl {
              url = "https://rubygems.org/gems/ffi-1.9.23.gem";
              sha256 = "0zw6pbyvmj8wafdc7l5h7w20zkp1vbr2805ql5d941g2b20pk4zr";
            };
          });
#          ffi = super.ffi.overrideAttrs (old: {
#            name = "ffi-1.9.18";
#            src = super.fetchurl {
#              url = "https://rubygems.org/gems/ffi-1.9.18.gem";
#              sha256 = "034f52xf7zcqgbvwbl20jwdyjwznvqnwpbaps9nk18v9lgb1dpx0";
#            };
#          });
        })
      ];
    }).vagrant
```
As you can see I tried also the latest version because the result doesn't change fro above. It still activated the ffi-1.9.18 gem. I'm quite probable doing something wrong.
