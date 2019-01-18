From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 15:56:50 +0000
Message-ID: <54266.c455594611@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-455594611
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 yep. Though this is much simpler and deprecates nothing. I couldn't compare though, because I don't understand how to build `darwin` pkgs... However, I imagine that following code:
```
      darwin = super.darwin // {
        inherit (darwin)
          dyld Libsystem xnu configd ICU libdispatch libclosure launchd CF;
```
will look like 
```
      _merge_darwin = true;
      darwin = {
        inherit (super.darwin)
          dyld Libsystem xnu configd ICU libdispatch libclosure launchd CF;
```
with my approach. This all requires checks, just as I found python infra doesn't use self-fixpoint in some cases (fixed those).
