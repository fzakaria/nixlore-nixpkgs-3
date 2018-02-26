From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 16:37:56 +0000
Message-ID: <35543.c368564057@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368564057
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @shlevy. @dtzWill has it it right. Cross compilation adds not one but *two* extra stages: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/cross/default.nix, giving us in total

1. Vanilla bootstrap stages: build=native, host=native, target=native
2. Vanilla final stage: build=native, host=native, target=native
3. Cross tools stage: build=native, host=native, target=foreign
4. Cross packages stage: build=native, host=target, target=target

You've a few times told me that I'm too trepid about extra rebuilds, but maybe this a good reason why :). By making as few packages as possible know about the target platform, I make stage 3 very small. (Vanilla final stage, crucially, is its own `buildPackages`, which allows the cross tools stage target-platform-agnostic packages to be identical since `f (fix f) = f``.)

----

> What is surprising is that `depsBuildBuild = [ ... ];` doesn't work.


> Actually, would `depsBuildBuild = [ gcc6 ]` work? I think that's the intended usage?
  
Yeah it should work; if it doesn't that's a bug. One needs the `buildPackages` in `depsBuildBuild = [ buildPackages.stdenv.cc ]` only because `stdenv` is a one a few attributes on a blacklist not to be spliced.
