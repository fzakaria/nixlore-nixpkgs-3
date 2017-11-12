From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: Fix php pcre by using external lib
Date: Sun, 12 Nov 2017 12:09:39 +0000
Message-ID: <31526.c343732628@nixpkgs.nixlore.dev>
In-Reply-To: <31526@nixpkgs.nixlore.dev>
References: <31526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31526#issuecomment-343732628
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @vcunat that we should use external pcre, both because unbundling is more maintanable and because the other approach as it is implemented in php is fragile. It bothers me that you add `pcreExternal` option, whereas we won't support it being off unless we merge #31525 too, but I suppose we can leave it hoping that no one will use it without a good reason.
