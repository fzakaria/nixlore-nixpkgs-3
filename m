From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Sun, 27 May 2018 15:17:33 +0000
Message-ID: <25485.c392338711@nixpkgs.nixlore.dev>
In-Reply-To: <25485@nixpkgs.nixlore.dev>
References: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485#issuecomment-392338711
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The etag function is at [ngx_http_core_module.c#L1582](https://github.com/nginx/nginx/blob/master/src/http/ngx_http_core_module.c#L1582)
called from [ngx_http_gzip_static_module](https://github.com/nginx/nginx/blob/master/src/http/modules/ngx_http_gzip_static_module.c#L231) and [ngx_http_static_module](https://github.com/nginx/nginx/blob/master/src/http/modules/ngx_http_static_module.c).

Making it dependent on the realpath of the file seems doable.
