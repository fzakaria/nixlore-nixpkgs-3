From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unison: fix build with ocamlPackages_4_09
Date: Sun, 15 Mar 2020 22:04:16 +0000
Message-ID: <82619.c599270915@nixpkgs.nixlore.dev>
In-Reply-To: <82619@nixpkgs.nixlore.dev>
References: <82619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82619#issuecomment-599270915
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local and remote instances need to be built with the same (or very close) Ocaml versions to communicate -- it could be good to pin it to a fixed version, but I don't know whether 4.09 is ideal. Debian/Ubuntu are shipping Unison 2.48 w/ Ocaml 4.08, Archlinux is using 4.09. The current default version in `nixpkg` is 4.07, which I cannot sync with my other hosts.

We could maybe add an configuration option to specify the Ocaml to use, if there is an easy way to make it select the correct patches.
