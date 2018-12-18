From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam: make pam_unix.so required, not sufficient
Date: Tue, 18 Dec 2018 23:24:28 +0000
Message-ID: <52488.c448410041@nixpkgs.nixlore.dev>
In-Reply-To: <52488@nixpkgs.nixlore.dev>
References: <52488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52488#issuecomment-448410041
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PsyanticY we don't use nscd's caching features - we only abuse it to use enabled nss modules: https://github.com/NixOS/nixpkgs/pull/50316/files#diff-09da2f18ff6731224a67af7f0081d111R250

So basically nscd never caches, and sssd's cache is used if configured properly.
