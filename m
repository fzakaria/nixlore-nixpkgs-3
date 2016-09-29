From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building libreoffice-fresh (5.2.1.2)
Date: Thu, 29 Sep 2016 10:15:23 +0000
Message-ID: <19071.c250426545@nixpkgs.nixlore.dev>
In-Reply-To: <19071@nixpkgs.nixlore.dev>
References: <19071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19071#issuecomment-250426545
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's disabled:

```
% sudo zpool get all storage                                                                                                                                                                     ~/st/default/notes
NAME     PROPERTY                    VALUE                       SOURCE
storage  size                        2.72T                       -
storage  capacity                    2%                          -
storage  altroot                     -                           default
storage  health                      ONLINE                      -
storage  guid                        5503139266589136962         default
storage  version                     -                           default
storage  bootfs                      -                           default
storage  delegation                  on                          default
storage  autoreplace                 off                         default
storage  cachefile                   -                           default
storage  failmode                    wait                        default
storage  listsnapshots               off                         default
storage  autoexpand                  off                         default
storage  dedupditto                  0                           default
storage  dedupratio                  1.00x                       -
storage  free                        2.66T                       -
storage  allocated                   59.7G                       -
storage  readonly                    off                         -
storage  ashift                      12                          local
storage  comment                     -                           default
storage  expandsize                  -                           -
storage  freeing                     0                           default
storage  fragmentation               0%                          -
storage  leaked                      0                           default
storage  feature@async_destroy       enabled                     local
storage  feature@empty_bpobj         active                      local
storage  feature@lz4_compress        active                      local
storage  feature@spacemap_histogram  active                      local
storage  feature@enabled_txg         active                      local
storage  feature@hole_birth          active                      local
storage  feature@extensible_dataset  enabled                     local
storage  feature@embedded_data       active                      local
storage  feature@bookmarks           enabled                     local
storage  feature@filesystem_limits   enabled                     local
storage  feature@large_blocks        enabled                     local
```

I don't remember setting it when I was creating the pool, but I might or might not have used `-O normalization=formD` back then.
