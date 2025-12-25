From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Check syntax also at build time
Date: Thu, 25 Dec 2025 14:46:45 +0000
Message-ID: <35395.c3691507541@nixpkgs.nixlore.dev>
In-Reply-To: <35395@nixpkgs.nixlore.dev>
References: <35395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35395#issuecomment-3691507541
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a few instances where silly mistakes like forgetting a `;` or writing incorrect `try_files` directives took down nginx, because the configuration built fine, but `nginx -t` failed in the pre start. Seems like there are some cases that are not handled by gixy.

If `nginx -t` is still that impure that it's not feasible to use it at build time after gixy, we could revisit running it during switch-to-configuration.
