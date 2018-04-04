From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't find libcdparanoia nor flac encoder
Date: Wed, 04 Apr 2018 11:55:14 +0000
Message-ID: <38325.c378574197@nixpkgs.nixlore.dev>
In-Reply-To: <38325@nixpkgs.nixlore.dev>
References: <38325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38325#issuecomment-378574197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably uses dlopen to load `libcdparanoia`. Therefore it either needs to be added to LD_LIBRARY_PATH: https://github.com/NixOS/nixpkgs/pull/25412 or needs to be marked as required with patchelf: https://github.com/NixOS/nixpkgs/pull/37920

`propagatedBuildInputs` will not work here and is wrong.
