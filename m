From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 58.0.3029.110 -> 59.0.3071.86
Date: Thu, 15 Jun 2017 21:04:42 +0000
Message-ID: <26512.c308865466@nixpkgs.nixlore.dev>
In-Reply-To: <26512@nixpkgs.nixlore.dev>
References: <26512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26512#issuecomment-308865466
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chrome prints this on stderr before crashing:

    (google-chrome:13350): GLib-GIO-ERROR **: No GSettings schemas are installed on the system

I presume the crash is because of one of these possibilities:

1. chrome 59 requires a new gtk package
2. the chrome 59 processes somehow lose important env vars (e.g. `GTK_DATA_PREFIX`), compared to chrome 58
