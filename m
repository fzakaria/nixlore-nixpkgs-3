From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook without GST (or GRL): makeWrapper doesn't understand the arg GI_TYPELIB_PATH
Date: Tue, 10 Dec 2019 18:18:59 +0000
Message-ID: <75443.c564164563@nixpkgs.nixlore.dev>
In-Reply-To: <75443@nixpkgs.nixlore.dev>
References: <75443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75443#issuecomment-564164563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We pass `"${gappsWrapperArgs[@]}"` directly to `wrapProgram`:

https://github.com/NixOS/nixpkgs/blob/3140fa89c51233397f496f49014f6b23216667c2/pkgs/build-support/setup-hooks/wrap-gapps-hook.sh#L15

and `gappsWrapperArgs` is an array, so the empty string should be passed as an argument when the variable does not exist.

And `makeWrapper` should just skip `--prefix` with empty value:

https://github.com/NixOS/nixpkgs/blob/3140fa89c51233397f496f49014f6b23216667c2/pkgs/build-support/setup-hooks/make-wrapper.sh#L69

I cannot reproduce the issue on master, nixos-unstable, nor do I recall ever seeing such issue. We have lot of packages not depending on GStreamer or Grilo, so I would expect the issue to pop up somewhere.
