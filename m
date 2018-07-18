From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: add derivation flags to enable some official patches
Date: Wed, 18 Jul 2018 21:59:54 +0000
Message-ID: <43579.c406087648@nixpkgs.nixlore.dev>
In-Reply-To: <43579@nixpkgs.nixlore.dev>
References: <43579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43579#issuecomment-406087648
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just discovered overlays thanks to you :) .
Here is what I was able to write:

```nix
self: super:

let
  stVersion = "0.8.1";

  alphaPatch = self.fetchpatch {
    name = "st-alpha.patch";
    url = "https://st.suckless.org/patches/alpha/st-alpha-${stVersion}.diff";
    sha256 = "18iw0bzmagcchlf5m5dfvdryn47kpdbcs1j1waq8vl1w2wvcg5al";
  };

  clipboardPatch = self.fetchpatch {
    name = "clipboard.patch";
    url = "https://st.suckless.org/patches/clipboard/st-clipboard-${stVersion}.diff";
    sha256 = "0gdjgzg2a98fph4sn4w210p39401mm4imkrllfyhc836bjyhi5pc";
  };

  hidecursorPatch = self.fetchpatch {
    name = "hidecursor.patch";
    url = "https://st.suckless.org/patches/hidecursor/st-hidecursor-${stVersion}.diff";
    sha256 = "02b4h375c2vd79f7cagki5fnx1ipygywlxn25c62kg529d7zfck0";
  };

in
{
  st = super.st.override {
    conf = import ./st.nix;
    patches = [alphaPatch clipboardPatch hidecursorPatch];
  };
}
```

It seems to work on my side. Can this be improved ? Is there any pattern we could extract and integrate into `st` derivation to make it easier for users to add patches ?
