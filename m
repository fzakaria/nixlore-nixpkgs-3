From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailpile now available as 1.0rc1
Date: Sat, 09 Sep 2017 09:51:22 +0000
Message-ID: <28111.c328267024@nixpkgs.nixlore.dev>
In-Reply-To: <28111@nixpkgs.nixlore.dev>
References: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111#issuecomment-328267024
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> those both sound like interesting options

I think if you don't like the idea of downstreams, and especially _multiple_ downstreams, I think you should strongly consider nix-bundle. That should allow you to build one bundle and distribute to all modern Linux' systems. You'd still have to write a .nix file to describe how to build mailpile, but that effort benefits all your users. (Even yourself!)

> Do people just "nix install https://github.com/..../foo/.nix" ? How are updates detected/handled?

No, it's not that simple, unfortunately. End users would then have to write a small Nix expression that imports the expression from you (https://github.com/foo/default.nix"). It is up to the user whether to fetch the latest file every time they update their system, or to lock down the initial version they built by specifying a sha256 sum for the upstream .nix file.
