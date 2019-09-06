From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Fri, 06 Sep 2019 19:40:07 +0000
Message-ID: <60833.r285062510@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#pullrequestreview-285062510
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS x86_64 with the default `enableWideVine` set to `false`,
- confirmed that chromium stable doesn't complain in the stdout or infobars
- confirmed that https://bitmovin.com/demos/drm does not detect widevine.

Tested on NixOS x86_64 with `enableWideVine` set to `true`,
- confirmed no rebuild of all of chromium
- confirmed that chromium stable doesn't complain in the stdout or infobars
- confirmed that https://bitmovin.com/demos/drm detects widevine
- confirmed that license is set to unfree

I have also been using earlier versions of this PR and confirmed that Netflix worked fine as well.

Reviewed-by: ivan <ivan@users.noreply.github.com>
