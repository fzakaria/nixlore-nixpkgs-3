From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerocool-font: init at 1.0
Date: Thu, 03 Jul 2025 16:09:57 +0000
Message-ID: <416336.r2983785284@nixpkgs.nixlore.dev>
In-Reply-To: <416336@nixpkgs.nixlore.dev>
References: <416336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416336#pullrequestreview-2983785284
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250703160957.3nAm4Juc2OApGz3IjDbheaLdSrcZX_77qJyjpn26Cf8@z>

Approved.

LGTM. (I am not sure if the latest commit convention requires squashing initial PRs.)

NOTE: I was initially unsure if using web.archive.org would work for URLs like `?f=zero_cool`. However, the `x-archive-src` in the curl result seems the content is correctly retrieved from web.archive.org, not the upstream URL.
```console
> curl -v 'https://web.archive.org/web/20250619041906/https://dl.dafont.com/dl/?f=zero_cool'
...
< x-archive-src: spn2-20250619041119/spn2-20250619022356-wwwb-spn28.us.archive.org-8002.warc.gz
```
```console
> tree
.
└── share
    └── fonts
        └── truetype
            └── ZeroCool.ttf

4 directories, 1 file
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 416336`
Commit: `bce82aa985fb57329e317e3207a1c619bd021c15`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zerocool_ttf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zerocool_ttf

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- zerocool_ttf

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- zerocool_ttf

Reviewed-by: kachick <kachick@users.noreply.github.com>
