From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: use clang for C compiler on Darwin
Date: Tue, 28 Apr 2020 17:08:45 +0000
Message-ID: <86223.rc416781029@nixpkgs.nixlore.dev>
In-Reply-To: <86223.patch.0de627500317@nixpkgs.nixlore.dev>
References: <86223@nixpkgs.nixlore.dev> <86223.patch.0de627500317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86223#discussion_r416781029
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -63,6 +63,8 @@ in lib.init bootStages ++ [
>               # `tryEval` wouldn't catch, wrecking accessing previous stages
>               # when there is a C compiler and everything should be fine.
>               then throw "no C compiler provided for this platform"
> +           else if crossSystem.isDarwin

How about?

```suggestion
           else if crossSystem.cc.isClang
```

(untested)
