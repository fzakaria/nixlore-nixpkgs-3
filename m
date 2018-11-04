From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: make extensible
Date: Sun, 04 Nov 2018 17:34:09 +0000
Message-ID: <49723.c435689366@nixpkgs.nixlore.dev>
In-Reply-To: <49723@nixpkgs.nixlore.dev>
References: <49723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49723#issuecomment-435689366
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, `newScope` defines a new `callPackage` function that allows (in this case) any of the packages in `gst_all_1` to automatically be passed to derivation functions. This allowed me to remove all the `inherit gst-plugins-base;` lines, and prevents errors like forgetting to pass the correct version of gstreamer.

`makeExtensible` adds the `extend` function, which allows packages in the attrset to be overridden. For example, previously you could have tried to override a package using something like this (in an overlay):
```
gst_all_1 = super.gst_all_1 // {
  gst-plugins-base = super.gst_all_1.gst-plugins-base.override (old: {
    enableWayland = false;
  });
};
```
In this case, `gst_all_1.gst-plugins-base` would refer to the overridden package, but `gst_all_1.gst-plugins-good` would still depend on the original `gst-plugins-base` package.

Now, the override could be done like this:
```
gst_all_1 = super.gst_all_1.extend (gstSelf: gstSuper: {
  gst-plugins-base = gstSuper.gst-plugins-base.override (old: {
    enableWayland = false;
  });
});
```
`gst-plugins-good` will now correctly be built with the overridden version of `gst-plugins-base`.

I based my implementation off of [`linuxPackagesFor`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L14356).
