From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restore cross-patch-shebangs branch
Date: Fri, 02 Nov 2018 17:12:00 +0000
Message-ID: <49608.rc230446020@nixpkgs.nixlore.dev>
In-Reply-To: <49608.rc230188284@nixpkgs.nixlore.dev>
References: <49608@nixpkgs.nixlore.dev> <49608.rc230188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49608#discussion_r230446020
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -278,8 +278,8 @@ in rec {
>      # enables patchShebangs above. Unfortunately, patchShebangs ignores our $SHELL setting
>      # and instead goes by $PATH, which happens to contain bootstrapTools. So it goes and
>      # patches our shebangs back to point at bootstrapTools. This makes sure bash comes first.

Yeah that sounds good! It might have to go in another PR for now - I'm more worried about fixing cross compilation right now.

One thing these are all going to need though is bash in the buildInputs. I think there's quite a few of those that don't have it right now.

I think we could also do an override here that does something like:

```
stdenv = super.stdenv // { mkDerivation = args: super.stdenv.mkDerivation (args // { strictDeps = true; }); };
```

To avoid individually setting all of these.
