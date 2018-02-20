From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx/modules: use eustas' brotli module, google one is abandoned
Date: Tue, 20 Feb 2018 20:11:50 +0000
Message-ID: <34943.c367103989@nixpkgs.nixlore.dev>
In-Reply-To: <34943@nixpkgs.nixlore.dev>
References: <34943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34943#issuecomment-367103989
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current ngx_brotli is very old and has a bug that causes nginx to om nom nom memory on every request in some configurations (such as brotli+ssl+pagespeed):

https://github.com/apache/incubator-pagespeed-ngx/issues/1518
