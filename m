From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: update to version 2.6.3
Date: Sun, 03 Nov 2013 12:59:11 +0000
Message-ID: <1155.c27644143@nixpkgs.nixlore.dev>
In-Reply-To: <1155@nixpkgs.nixlore.dev>
References: <1155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1155#issuecomment-27644143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get eval error:

```
$ nix-env -f . -qa '*' --meta --xml --drv-path --show-trace
error: while evaluating the attribute `postInstall' of the derivation `quodlibet-2.6.3-with-gst-plugins' at `/home/bfo/nixpkgs2/pkgs/development/python-modules/generic/default.nix:51:3':
while evaluating `optionalString' at `/home/bfo/nixpkgs2/lib/strings.nix:55:26':
while evaluating `concatStringsSep' at `/home/bfo/nixpkgs2/lib/strings.nix:33:33':
while evaluating `fold' at `/home/bfo/nixpkgs2/lib/lists.nix:24:19':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating `fold'' at `/home/bfo/nixpkgs2/lib/lists.nix:27:15':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/lib/strings.nix:14:32':
while evaluating an anonymous function at `/home/bfo/nixpkgs2/pkgs/applications/audio/quodlibet/default.nix:53:16':
cannot coerce a boolean to a string
```

Line 53 is `map (s: s + "/lib/gstreamer-0.10")` from this block:

```
      ${ stdenv.lib.concatStringsSep ":"
         (map (s: s + "/lib/gstreamer-0.10")
           (stdenv.lib.filter (s: s != null) [
             gst_plugins_base gst_plugins_good gst_plugins_ugly gst_plugins_bad
           ])) }

```

I don't understand why nix sees the types as booleans, I thought they were packages/paths/strings.
