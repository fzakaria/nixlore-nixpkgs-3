From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-7_x: 7.9.0 -> 7.10.0
Date: Wed, 24 May 2017 19:14:38 +0000
Message-ID: <25539.c303823570@nixpkgs.nixlore.dev>
In-Reply-To: <25539@nixpkgs.nixlore.dev>
References: <25539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25539#issuecomment-303823570
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve just noticed that we use the same `no-xcode.patch` file for v4, v6 and v7 but gyp was only updated in v7 so the updated patch is also only required for v7.
I updated this PR and introduced a separate `no-xcode-v7.patch` file which will be only used for nodejs v7.
I’ve tested all 3 nodejs versions on darwin.
