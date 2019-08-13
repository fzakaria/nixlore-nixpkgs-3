From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Tue, 13 Aug 2019 11:58:25 +0000
Message-ID: <66532.rc313357038@nixpkgs.nixlore.dev>
In-Reply-To: <66532.rc313342324@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev> <66532.rc313342324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#discussion_r313357038
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.16.0.patch b/pkgs/servers/http/nginx/nix-etag-1.16.0.patch
> @@ -0,0 +1,163 @@
> [...]
> +--- a/src/http/ngx_http_core_module.h
> ++++ b/src/http/ngx_http_core_module.h
> +@@ -485,7 +485,7 @@ ngx_int_t ngx_http_core_content_phase(ngx_http_request_t *r,
> + void *ngx_http_test_content_type(ngx_http_request_t *r, ngx_hash_t *types_hash);
> + ngx_int_t ngx_http_set_content_type(ngx_http_request_t *r);
> + void ngx_http_set_exten(ngx_http_request_t *r);
> +-ngx_int_t ngx_http_set_etag(ngx_http_request_t *r);
> ++ngx_int_t ngx_http_set_etag(ngx_http_request_t *r, ngx_str_t *path);

Same concern, I don't think we should ever change API of any programs that we patch (i.e. no headers changes).
