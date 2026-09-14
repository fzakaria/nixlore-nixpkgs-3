From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fontc: 0.6.0 -> 2.0.1, switch to fetchFromGitHub, enable tests, modernize
Date: Mon, 14 Sep 2026 21:42:50 +0000
Message-ID: <561525.r5203111387@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525#pullrequestreview-5203111387
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260914214250.NPRFc-xMLwMMA9hDqEY8McD90pseftEMF5KjG5rIpf0@z>

Approved.

I tested with the following steps.
```console
> curl -OL https://raw.githubusercontent.com/googlefonts/Inconsolata/refs/tags/v3.000/sources/Inconsolata-vf.glyphs
> fontc Inconsolata-vf.glyphs
> shaperglot check build/font.ttf English
Font fully supports en_Latn (English): 95%
   SKIP: Small caps for Latin letters check skipped
```
LGTM :+1:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561525`
Commit: `83c1becfd444d3753f332e80b2bf7d31c5d6f658`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---

**nitpick:** Addditional modernazations

These are not directly related to this change, but they help keep the package healthy.

* Enable `__structuredAttrs`
* Add `versionCheckHook`

Reviewed-by: kachick <kachick@users.noreply.github.com>
