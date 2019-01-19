From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't use yarn pkg on Mojave/XCode10
Date: Sat, 19 Jan 2019 07:48:31 +0000
Message-ID: <48705.c455758266@nixpkgs.nixlore.dev>
In-Reply-To: <48705@nixpkgs.nixlore.dev>
References: <48705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48705#issuecomment-455758266
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The trick seems to be override with nodejs 10 or 11 https://github.com/NixOS/nixpkgs/issues/53820#issuecomment-453702804. I got it working with nodejs-11_x. This way you'll get a binary substitute from the cache too 😀. e.g.

```bash
nix-shell -p '(yarn.override { nodejs = nodejs-11_x; })'
```

Probably nixpkgs should be updated to use a later version of nodejs than 8 by default — something more likely to be in the binary cache. Recently, I tried `nix-shell -p yarn` and nodejs-8_x failed to be found and also failed to compile. Today, (after updating my channel a few times in the meantime, unfortunately), `nix-shell -p yarn` seems to be compiling yarn without error so far (but I probably can't wait for this to finish on my machine).

### Nix Info

```sh-session
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(steshaw): `"nixpkgs-19.03pre166683.088cb13aee0"`
 - nixpkgs: `/Users/steshaw/.nix-defexpr/channels/nixpkgs`
```
