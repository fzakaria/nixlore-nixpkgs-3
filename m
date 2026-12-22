From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.2 -> 5.8.0
Date: Tue, 22 Dec 2026 12:14:02 +0000
Message-ID: <605550.r6459614467@nixpkgs.nixlore.dev>
In-Reply-To: <605550@nixpkgs.nixlore.dev>
References: <605550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605550#pullrequestreview-6459614467
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222121402.VU8DHnn_IQ0GcP6SgSByAEDoUST_txG2kXpoVNbPh1Y@z>

Approved.

photoview failure unrelated, [already broken](https://hydra.nixos.org/build/357779590/step/2/log)
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605550`
Commit: `581eb9eb659d36dd029529ef99ecdcf06e58cc4f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- photoview

  ✅ 2 packages built:

- darktable
- photoprism

---

photoview
<pre>vendor/github.com/strukturag/libheif/go/heif/heif.go:640:78: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:53: cannot use uint32(colorspace) (value of type uint32) as C.heif_colorspace value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:661:73: cannot use uint32(chroma) (value of type uint32) as C.heif_chroma value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:684:45: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:690:46: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:696:54: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:702:60: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: cannot use uint32(channel) (value of type uint32) as C.heif_channel value in variable declaration
vendor/github.com/strukturag/libheif/go/heif/heif.go:1090:47: too many errors
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
# github.com/mattn/go-sqlite3
sqlite3-binding.c: In function &#x27;sqlite3ShadowTableName&#x27;:
sqlite3-binding.c:123133:9: warning: assignment discards &#x27;const&#x27; qualifier from pointer target type [-Wdiscarded-qualifiers]
123133 |   zTail = strrchr(zName, &#x27;_&#x27;);
       |         ^
# github.com/Kagami/go-face
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set</pre>

Reviewed-by: returntoreality <returntoreality@users.noreply.github.com>
