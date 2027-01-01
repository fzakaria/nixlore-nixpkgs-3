From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib-networking: switch from gnutls to openssl
Date: Fri, 01 Jan 2027 16:11:52 +0000
Message-ID: <609005.r6584502561@nixpkgs.nixlore.dev>
In-Reply-To: <609005@nixpkgs.nixlore.dev>
References: <609005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609005#pullrequestreview-6584502561
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is a good idea. From https://gitlab.gnome.org/GNOME/glib-networking/-/blob/2.90.1/meson_options.txt?ref_type=tags#L1-3:

> The OpenSSL backend is provided for systems where licensing considerations prohibit use of certain dependencies of GnuTLS. General-purpose Linux distros should leave it disabled. Please don't second-guess our defaults.

More things I noticed:

- Something's off with your commit signatures (wrong email?), just FYI
- Your split of the diff into commits looks odd. For example, you're enabling tests in the first commit while claiming you're enabling tests in the second commit
