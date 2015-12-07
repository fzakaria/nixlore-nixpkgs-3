From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Mon, 07 Dec 2015 18:19:07 +0000
Message-ID: <11167.c162613202@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#issuecomment-162613202
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried using this on top of the current `nixos-unstable` channel: https://github.com/bendlas/nixpkgs/tree/dunst-service-fail

I get failures in documentation generation
```
building path(s) ‘/nix/store/zlq97dfabijy4ms5k27wrdacy5gcbag1-nixos-manual’
options-db.xml:7978: namespace error : Failed to parse QName 'http:'
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : error parsing attribute name
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : attributes construct error
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : Couldn't find end of Start Tag http: line 7978
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: namespace error : Failed to parse QName 'http:'
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : error parsing attribute name
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : attributes construct error
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
options-db.xml:7978: parser error : Couldn't find end of Start Tag http: line 7978
<http://developer.gnome.org/pango/stable/PangoMarkupFormat.html>.
      ^
man-configuration.xml:34: element include: XInclude error : could not load options-db.xml, and no fallback was found
./man-pages.xml:8: element refmiscinfo: Relax-NG validity error : Invalid sequence in interleave
./man-pages.xml:34: element include: Relax-NG validity error : Element refsection has extra content: include
./man-pages.xml:29: element refsection: Relax-NG validity error : Element refentry has extra content: refsection
./man-pages.xml:3: element reference: Relax-NG validity error : Element reference failed to validate content
./man-pages.xml fails to validate
manual.xml:39: element include: XInclude error : could not load options-db.xml, and no fallback was found
builder for ‘/nix/store/wnl9sr61cvzayjvs4rdzlj315rk3lcaa-nixos-manpages.drv’ failed with exit code 3
manual.xml:39: element include: Relax-NG validity error : Did not expect element include there
manual.xml:39: element include: Relax-NG validity error : Expecting element example, got include
manual.xml:39: element include: Relax-NG validity error : Expecting element bridgehead, got include
manual.xml:39: element include: Relax-NG validity error : Expecting element annotation, got include
manual.xml:39: element include: Relax-NG validity error : Element appendix failed to validate content
manual.xml fails to validate
builder for ‘/nix/store/pj7n5zzhfnkm4sqwqn9rkmcx40hl0h15-nixos-manual.drv’ failed with exit code 3
```
