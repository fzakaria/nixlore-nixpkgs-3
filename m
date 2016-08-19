From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Fri, 19 Aug 2016 20:26:12 +0000
Message-ID: <17844.c241125986@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241125986
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you can fix the issue by adding vala to buildInputs of libsecret.

Should be fine with the latest vala.

~~I'm afraid it's a bit more involved then that: https://developer.gnome.org/libsecret/unstable/using-vala.html . I've greped through the latest 32.1 tarball and there's no indications of libsecret or lsecret so it's probably true for the recent versions as well.

A greater concern is that libsecret is designed to replace gnome-keyring. And I'm concerned compiling vala with libsecret support will break the gnome-keyring support... If that the case, it will be necessary to add an optional argument for libsecret support including a patch and the build input that defaults to false.~~
