From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.44.0 -> 3.45.2
Date: Mon, 15 Jul 2019 07:21:14 +0000
Message-ID: <64765.r261658762@nixpkgs.nixlore.dev>
In-Reply-To: <64765@nixpkgs.nixlore.dev>
References: <64765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64765#pullrequestreview-261658762
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
binary (only tested calibre) works

Only thing odd i can see is that most of the executables have 3 layers of wrapping, but that wasn't introduced as part of this bump. :)

```
$ ls ./results/calibre/bin/
calibre                                 ..calibre-smtp-wrapped-wrapped          ebook-viewer
calibre-complete                        calibre-uninstall                       .ebook-viewer-wrapped
.calibre-complete-wrapped               .calibre-uninstall-wrapped              .ebook-viewer-wrapped_
.calibre-complete-wrapped_              .calibre-uninstall-wrapped_             ..ebook-viewer-wrapped-wrapped
..calibre-complete-wrapped-wrapped      ..calibre-uninstall-wrapped-wrapped     fetch-ebook-metadata
...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
