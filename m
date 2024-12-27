From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gimp3: init at 3.0.2
Date: Fri, 27 Dec 2024 04:32:19 +0000
Message-ID: <67576.c2563303486@nixpkgs.nixlore.dev>
In-Reply-To: <67576@nixpkgs.nixlore.dev>
References: <67576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67576#issuecomment-2563303486
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this PR abandoned?

I update it as time permits. Just bumped it to 3.0.0-RC1.



> also btw there's a bug where the meson build type is wrong so there's no optimization and the performance sucks

How do you determine that? We use the `plain` meson build type so the optimization flags from stdenv should apply. This should be `-O2` by default IIRC.

**Edit:** Yeah, default-enabled [`fortify` hardening](https://nixos.org/manual/nixpkgs/unstable/#fortify) does `-O2`, which should be the same as the [`debugoptimized` mode of Meson](https://mesonbuild.com/Builtin-options.html#details-for-buildtype), which [GIMP defaults to](https://gitlab.gnome.org/GNOME/gimp/-/blob/f9cb8ba69fde60f171ff53edf77d632d4583f20f/meson.build#L7).
