From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginx: fix failure to serve on aliases with regex captures
Date: Tue, 13 Aug 2019 11:41:44 +0000
Message-ID: <66532.rc313351013@nixpkgs.nixlore.dev>
In-Reply-To: <66532@nixpkgs.nixlore.dev>
References: <66532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66532#discussion_r313351013
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/nix-etag-1.16.0.patch b/pkgs/servers/http/nginx/nix-etag-1.16.0.patch
> @@ -0,0 +1,163 @@
> [...]
> ++
> ++        etag->value.len = ngx_sprintf(etag->value.data, "\"%xT-%xO\"",
> ++                                      r->headers_out.last_modified_time,
> ++                                      r->headers_out.content_length_n)
> ++                          - etag->value.data;
> ++    }
> +
> +     r->headers_out.etag = etag;

Same here: `ngx_free(real);`
