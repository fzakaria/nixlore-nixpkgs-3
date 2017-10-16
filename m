From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard - waiting for DNS before trying to start the interface
Date: Mon, 16 Oct 2017 12:58:31 +0000
Message-ID: <30459.c336878762@nixpkgs.nixlore.dev>
In-Reply-To: <30459@nixpkgs.nixlore.dev>
References: <30459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30459#issuecomment-336878762
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, thanks for the clarification. So:

```
hosts:     files mymachines mdns_minimal [!UNAVAIL=return] dns mdns myhostname
```

Are any of these tweaked by you? Or is this a standard NixOS situation? For comparison, my line (from a different distro) just looks like:

```
hosts:       files dns
```

So one line in `files mymachines mdns_minimal [!UNAVAIL=return] dns mdns myhostname` is returning EAI_NONAME instead of EAI_AGAIN like it should. Can you figure out which of these is responsible for that? For example, I could imagine `[!UNAVAIL=return]` is a bit problematic.

It looks like this is a NixOS-particularity: https://github.com/NixOS/nixpkgs/blob/72a64ea4f1f32d77b1fd34eb07efc904ae415f6b/nixos/modules/config/nsswitch.nix#L21

It was caused by commit https://github.com/NixOS/nixpkgs/commit/987aac77945e2bee070723c9758f8173e9e7e974 . This commit changed the more sensible `[NOTFOUND=return]` to `[!UNAVAIL=return]`. Neither the commit message nor the related issue #18183 address the reasoning for this particular change. I suspect it was accidental.

This is only a hypothesis. We won't know until @sjau tests it out, by changing  `[!UNAVAIL=return]` to `[NOTFOUND=return]`.
