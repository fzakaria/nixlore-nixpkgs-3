From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected binary substitution of a leaf package with binary caches disabled
Date: Sun, 10 Apr 2016 22:38:43 +0000
Message-ID: <14201.c208086356@nixpkgs.nixlore.dev>
In-Reply-To: <14201@nixpkgs.nixlore.dev>
References: <14201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14201#issuecomment-208086356
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It got worse on current `staging` (`a310fd4662fde6aa907d78af9e3e57b2b1510f76`):

```
[deepfire@andromedae:~]$  nix-env --upgrade --leq firefox; nix-env --upgrade --leq chromium; nix-env --upgrade --leq libreoffice
upgrading ‘firefox-43.0.4’ to ‘firefox-45.0’
these paths will be fetched (167.59 MiB download, 684.38 MiB unpacked):
  [cut by vcunat]
fetching path ‘/nix/store/ysw10yhy3akzvxdywa0a9ngh95njwgv3-damageproto-1.2.1’...
  [cut by vcunat]
building path(s) ‘/nix/store/9jrifli21qacwl4nns12zwnd4hpq8hrb-user-environment’
upgrading ‘chromium-47.0.2526.106’ to ‘chromium-49.0.2623.87’
these derivations will be built:
  /nix/store/f6apgpcw951bryf8jq1v0w09a5dimn5i-chromium-source-49.0.2623.87.drv
  /nix/store/c7am7g9606ym9x2w5mm5zclh5frng9ng-chromium-49.0.2623.87.drv
  /nix/store/75jf2i6i0w5jrwgjd1f8j78wcc0mijb2-chromium-49.0.2623.87.drv
these paths will be fetched (439.20 MiB download, 473.50 MiB unpacked):
  /nix/store/075cdcdzal6vswpl1lys8c40nwaqs245-dotconf-1.3
  [cut by vcunat] 
building path(s) ‘/nix/store/2bk3sx95pamf9wr1y1m1imaczm3aj3cj-chromium-source-49.0.2623.87-bundled’, ‘/nix/store/44rfdzjp5n6ysccpb290lpfqkrrxa90l-chromium-source-49.0.2623.87’, ‘/nix/store/4pbsjj5da9vp7y47gv1xizaxswhq4can-chromium-source-49.0.2623.87-main’
building path(s) ‘/nix/store/0w54h2pa2ap2ahb02bj2vfm4ny3h59vq-chromium-49.0.2623.87’
```
