From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Thu, 05 Sep 2019 21:13:53 +0000
Message-ID: <60833.r284545819@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#pullrequestreview-284545819
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Because redistributing `libwidevinecdm.so` is not allowed, I think we need `meta.license` to get set to `licenses.unfree` when `enableWideVine` is set to `true`. `enableWideVine` is false by default, but someone could set it to true and the widevine blob would end up in Hydra, which would be bad.
