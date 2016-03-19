From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl doesn't work in nix-shell because of $SSL_CERT_FILE=/no-cert-file.crt default
Date: Sat, 19 Mar 2016 22:06:04 +0000
Message-ID: <13744.c198795501@nixpkgs.nixlore.dev>
In-Reply-To: <13744@nixpkgs.nixlore.dev>
References: <13744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13744#issuecomment-198795501
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There certainly is an asymmetry here in the way `nix-shell` handles certificates. If you set `$SSL_CERT_FILE` explicitly, then your settings are inherited and everything works as expected. If you don't set `$SSL_CERT_FILE`, however, then you say, basically, that you want to use the defaults that have been compiled into the programs, but `nix-shell` undermines that choice by setting `$SSL_CERT_FILE` to a bogus location for you, thereby preventing tools like `curl` from using their built-in default behavior. My intuition says that if `$SSL_CERT_FILE` isn't set outside of `nix-shell`, then it shouldn't be set inside of it either -- at least that seems like the most consistent behavior to me. Whether that choice would have other unintended consequences or not, I cannot say right now.
