From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Tue, 05 Nov 2019 22:24:39 +0000
Message-ID: <70352.c550050570@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-550050570
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is in this PR you set `-Dimportd=true`, which activates [this `if`](https://github.com/systemd/systemd/blob/v243/meson.build#L1240) and then, if `zlib` is not found, [this `if`](https://github.com/systemd/systemd/blob/v243/meson.build#L1245) should trigger and configure should fail with an error. And `HAVE_ZLIB` [is only ever set to 1](https://github.com/systemd/systemd/blob/v243/meson.build#L1091) if `zlib` was actually found, of course.
