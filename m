From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Don't force-override curl's gssSupport to on unnecessarily
Date: Mon, 12 Aug 2019 22:50:37 +0000
Message-ID: <66506.c520623480@nixpkgs.nixlore.dev>
In-Reply-To: <66506@nixpkgs.nixlore.dev>
References: <66506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66506#issuecomment-520623480
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for clarification, the previous version of the code was equivalent to this:

```
       gssSupport =
        if stdenv.isDarwin || stdenv.hostPlatform.isWindows
          then false
          else true
```

and I've made it this:

```
       gssSupport =
        if stdenv.isDarwin || stdenv.hostPlatform.isWindows
          then false
          else old.gssSupport or true; # `? true` is the default
```
