From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add uim: A multilingual input method framework.
Date: Fri, 25 Jul 2014 14:35:16 +0000
Message-ID: <2450.c50157794@nixpkgs.nixlore.dev>
In-Reply-To: <2450@nixpkgs.nixlore.dev>
References: <2450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2450#issuecomment-50157794
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 we don't do that for gdkpixbuf. The immodules.cache can be created by a derivation that pulls in all im modules. Then creates the immodules.cache that can be used by wrappers. Wrappers are already there for every gtk app due to gdkpixbuf and other stuff.
This derivation will have a setup-hook that sets GTK2_IM_MODULE and GTK3_IM_MODULE to the immodules.cache.

Then `buildInputs = [ immodules ];` and `--set GTK_IM_MODULE "$GTK3_IM_MODULE"`
