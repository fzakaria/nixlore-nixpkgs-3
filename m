From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Sun, 17 Jan 2016 17:13:21 +0000
Message-ID: <11944.c172354125@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-172354125
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose overriding nested packages could be made easier / more DWIM if `packageOverrides` would be special cased for attribute sets marked with `recurseIntoAttrs`.

That is, since `xorg` is marked `recurseIntoAttrs`, the following would do a nested update of `xorg.xmessage` instead of assigning `xorg` to a singleton attribute set containing just `xmessage` (like the current implementation does):

```
/* NOTE: hypothetical syntax */
{
  packageOverrides = pkgs: rec {
    xorg.xmessage = pkgs.xorg.xmessage.override {
      /* whatever you want */
    };
  };
}
```
