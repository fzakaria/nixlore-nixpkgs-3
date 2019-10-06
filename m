From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: add a themePackages module option so themes are not installed globally
Date: Sun, 06 Oct 2019 15:43:49 +0000
Message-ID: <70494.c538759351@nixpkgs.nixlore.dev>
In-Reply-To: <70494@nixpkgs.nixlore.dev>
References: <70494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70494#issuecomment-538759351
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like this change. It restricts sddm theming without any obvious purpose. It's useful to have `environment.systemPackages` apply in many different places. That way a package can provide for instance fonts, icons, plasma5 themes, and sddm themes all in one place.

In addition, I think this is a breaking change? Users need to move all of their sddm themes from `environment.systemPackages` to `sddm.themePackages`.
