From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox,thunderbird: add the option for libmenu based patch
Date: Wed, 11 Dec 2024 22:54:14 +0000
Message-ID: <73860.c2537366488@nixpkgs.nixlore.dev>
In-Reply-To: <73860@nixpkgs.nixlore.dev>
References: <73860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73860#issuecomment-2537366488
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing at `wontfix` then. If anyone desperately wants it, you can add it using an override. 

Something like this:
```nix
with pkgs;
firefox.overrideAttrs (previous: {
  patches = (previous.patches or [ ]) ++ [
    (fetchpatch {
      url = "...";
      hash = "...";
    })
  ];
})
```

(Beware: This will force you to recompile Firefox!)

Adding the patches to Thunderbird is similar to above; I leave it as an exercise to the reader.
