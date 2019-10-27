From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shotgun: init at 2.2.0
Date: Sun, 27 Oct 2019 16:48:00 +0000
Message-ID: <72100.c546712577@nixpkgs.nixlore.dev>
In-Reply-To: <72100@nixpkgs.nixlore.dev>
References: <72100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72100#issuecomment-546712577
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you take a look at aarch64 failure? https://logs.nix.ci/?key=nixos/nixpkgs.72100&attempt_id=5f20f4d4-9951-48dc-9297-78efdf332769
```
error[E0308]: mismatched types
   --> src/xwrap.rs:251:30
    |
251 |         xlib::XParseGeometry(g.as_ptr() as *const i8, &mut x, &mut y, &mut w, &mut h);
    |                              ^^^^^^^^^^^^^^^^^^^^^^^ expected u8, found i8
    |
    = note: expected type `*const u8`
               found type `*const i8`
```

It looks like an upstream issue and might be easy to fix. Could you report it?

For now, we can add "aarch64-linux" to `meta.badPlatforms`.
