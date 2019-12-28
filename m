From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add locations option to virtualHosts
Date: Sat, 28 Dec 2019 14:56:04 +0000
Message-ID: <76583.c569423758@nixpkgs.nixlore.dev>
In-Reply-To: <76583@nixpkgs.nixlore.dev>
References: <76583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76583#issuecomment-569423758
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid using `unsafeDiscardStringContext` unless you can prove that it will work as intended. For example in your second example, because the only reference to `pkgs.someWebApp` is without context, `nixos-rebuild switch` won't build `pkgs.someWebApp` and the httpd config will be left with a dangling reference in there. So it's quite risky.

Probably the best approach is to copy the nginx model and have a set of HTTP aliases that map back to roots. Collect all the roots into a list and then generate the read-only directory entries.
