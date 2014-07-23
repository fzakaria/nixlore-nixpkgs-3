From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Wed, 23 Jul 2014 14:33:21 +0000
Message-ID: <2450.c49881769@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-49881769
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd rather do what gdkpixbuf does. With a setup hook that sets `GTK2_IM_MODULE_FILE` and `GTK3_IM_MODULE_FILE`. All gtk programs are wrapped anyway to set the pixbuf variable, so it's about doing --set GTK_IM_MODULE_FILE "$GTK3_IM_MODULE_FILE" for gtk3 apps, similar for gtk2. That makes applications work outside nixos.
