From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: disable sound by default, if stateVersion >= 18.03
Date: Thu, 22 Feb 2018 20:12:03 +0000
Message-ID: <35355.c367807036@nixpkgs.nixlore.dev>
In-Reply-To: <35355@nixpkgs.nixlore.dev>
References: <35355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35355#issuecomment-367807036
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand. I'm okay with this level of breakage, as the stateVersion has been around for several years now, is well documented, and long time users have had several opportunities (and will have another opportunity) to catch this problem via the release notes before their configuration breaks.

Ugh, can't we at the very least generate a warning if you don't have `stateVersion` set? Surely I'm not alone here.

Now, as to the implementation.

```
+  # Enable sound.
+  # sound.enable = true;
+  # hardware.pulseaudio.enable = true;
+
```

`hardware.pulseaudio.enable = true;` line is out of scope of this PR and belongs to the discussion of #35292. Lets not repeat all of that here. "Hey, its just a comment" is not an argument. I'm absolutely serious. Please, remove that line.

```
-  config = mkIf config.sound.enable {
+  config = {
+      sound.enable = mkDefault (!versionAtLeast config.system.stateVersion "18.03");
+    } // mkIf config.sound.enable {
```

This is ugly and probably won't work (lacks parens). Why don't you just put that expression into the `default = ` where it belongs? The manual build can then be made deterministic again by defining `defaultText`.
