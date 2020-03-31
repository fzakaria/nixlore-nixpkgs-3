From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Tue, 31 Mar 2020 20:54:07 +0000
Message-ID: <83111.c606869612@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#issuecomment-606869612
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to fix an embarrassing NUL-termination bug in the H2O patch, confirming my suspicions about my ability to write correct C code. (The outputted headers seemed fine, but I can't tell you whether that's due to callers guarding with `.len`, `calloc`/`memset` at allocation time, or just luck.)

I also decided against backporting these changes to nginx; I started moving the Nix store ETag calculation code to `ngx_http_static_module.c` to more properly fix the issue that #80671 worked around, but ran into the issue that it'd need patching `ngx_http_{gzip,brotli}_static_module.c` too and likely involve a lot of code duplication. So I gave up instead.

If anyone does want to adjust the nginx patch, my suggested approach to allow `ngx_http_set_etag` to set the ETag correctly would be to have `ngx_open_cached_file` cache the relevant path information in `ngx_open_file_info_t`, and store a pointer to the latter in `ngx_http_request_t`.  It's kind of a mess, though.

@GrahamcOfBorg test caddy2-etag h2o-etag
