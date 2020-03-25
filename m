From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add option to enable ozone (for Wayland)
Date: Wed, 25 Mar 2020 18:25:28 +0000
Message-ID: <82919.c604008262@nixpkgs.nixlore.dev>
In-Reply-To: <82919@nixpkgs.nixlore.dev>
References: <82919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82919#issuecomment-604008262
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build seems to be failing now as it is unable to find several GBM definitions, including GBM_BO_USE_TEXTURING. It looks like mesa includes a very old version of gbm that doesn't have these options. If I don't use the system gbm Chrome will not start as it is unable to find libgbm.so (which should be in mesa)
