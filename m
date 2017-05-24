From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Wed, 24 May 2017 14:32:19 +0000
Message-ID: <25892.c303742175@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-303742175
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed the second version of the patchset which implements what we've outlined above:

1. Revert GTK3 patch which breaks DPI autodetection;
2. Add global `Xresources` option (for convenience);
3. Drop DPI settings from fontconfig (rename the option; also don't set `dpi` options in fontconfig configuration at all -- it should use Xft values by default);
4. Set `Xft.dpi` when `services.xserver.dpi` is set;
5. Mention in the documentation that one is recommended to avoid `services.xserver.dpi` if possible (it forces the same value for all monitors).
