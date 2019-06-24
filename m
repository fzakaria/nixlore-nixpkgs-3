From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use -isystem for dependency headers
Date: Mon, 24 Jun 2019 15:45:43 +0000
Message-ID: <63712.c505067307@nixpkgs.nixlore.dev>
In-Reply-To: <63712@nixpkgs.nixlore.dev>
References: <63712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63712#issuecomment-505067307
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, `cc-wrapper` uses `-isystem` for depencency includes and `-F` for frameworks: https://github.com/NixOS/nixpkgs/blob/c438c0e0b71c3b4be174486b0a5f60c67dd09721/pkgs/build-support/cc-wrapper/setup-hook.sh#L74

The problem in #59929 was that a dependency was being picked up using `pkg-config`, and the `.pc` file specified `-I` flags.
