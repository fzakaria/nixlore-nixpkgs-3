From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnotify: 0.7.7 -> 0.7.8
Date: Mon, 08 Apr 2019 08:27:47 +0000
Message-ID: <59074.c480735708@nixpkgs.nixlore.dev>
In-Reply-To: <59074@nixpkgs.nixlore.dev>
References: <59074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59074#issuecomment-480735708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while switching to meson, libnotify/meson.build started setting the `--version-script` parameter, which doesn't exist on the MacOS linker.

We could patch it out, or upstream some sort of detection, similar to here: 
https://github.com/mkhl/mrsh/commit/6a31bd9754fcf2ef9579eea65d271341ba1610e3#diff-969b60ad3d206fd45c208e266ccfed38R43
