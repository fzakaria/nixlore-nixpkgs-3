From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 01 Nov 2018 22:53:17 +0000
Message-ID: <38991.c435213878@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-435213878
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out myself:

The solution is to remove old programs that use older glibc versions that have been installed via nix-env from your profile (via `nix-env -e`). 

I do think it's a bug that previously installed programs break regardless of what the glibc maintainers did or did not do.
