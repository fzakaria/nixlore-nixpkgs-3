From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl should try a different mirror if the original returned unexpected contents
Date: Tue, 17 Mar 2015 05:14:35 +0000
Message-ID: <2284.c82109867@nixpkgs.nixlore.dev>
In-Reply-To: <2284@nixpkgs.nixlore.dev>
References: <2284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2284#issuecomment-82109867
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I guess the problem you mention would also happen today if your network connection is flaky and connections break frequently, right?

e.g. If the tarball is 1 GB, but curl fails after downloading (on average) 500 MB and never completes, and you have 100 mirrors, Nix would end up downloading 50 GB of data for a 1 GB file.

So probably it wouldn't be wise to attempt to download from 100 mirrors even if this is not implemented...
