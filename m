From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error in texlive-combined-2016
Date: Sat, 22 Apr 2017 15:26:01 +0000
Message-ID: <25061.c296380637@nixpkgs.nixlore.dev>
In-Reply-To: <25061@nixpkgs.nixlore.dev>
References: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061#issuecomment-296380637
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr Thanks for looking into this! I tried again and the test case I used earlier is actually fine. However, the following still fails for me:
```
let 
  pkgs = import <nixpkgs> {};
in
  (pkgs.texlive.combine {
    inherit (pkgs.texlive)
    scheme-medium;
  })
```
