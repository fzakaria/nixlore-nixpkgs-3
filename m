From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 20:02:07 +0000
Message-ID: <51161.c442585121@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442585121
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@develCuy I get the following error:

```
15:31.30 /build/palemoon-src/services/sync/modules/service.js: WARNING: no preprocessor directives found
15:38.07 /build/palemoon-src/application/palemoon/base/content/autocomplete.xml: WARNING: no preprocessor directives found
15:39.14 /build/palemoon-src/application/palemoon/themes/linux/autocomplete.css: WARNING: no preprocessor directives found
15:39.34 Packaging quitter@mozilla.org.xpi...
15:39.45 331 compiler warnings present.
15:39.90 Notification center failed: Install the python dbus module to get a notification when the build finishes.
15:39.90 We know it took a while, but your build finally finished successfully!
To view resource usage of the build, run |mach resource-usage|.
To take your build for a test drive, run: |mach run|
glibPreInstallPhase
installing
cp: cannot stat '/nix/store/lzg5ysvkjb1h9p93pqfx1j06b8wzgsg1-palemoon-src/browser/branding/official/default16.png': No such file or directory
builder for '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' failed with exit code 1
error: build of '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' on 'ssh://yl@zeus.home.nasreddine.com' failed: builder for '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' failed with exit code 1
builder for '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' failed with exit code 1
error: build of '/nix/store/cmppnmxwk9x29kj76ww5dgzqkdp6qvlv-palemoon-28.2.1.drv' failed
h
```

This looks to be coming from [here](https://github.com/NixOS/nixpkgs/pull/51161/files#diff-69bbebbec4f30b6409140789f9bd2967R107)
