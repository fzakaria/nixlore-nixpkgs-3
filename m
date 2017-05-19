From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override package version help
Date: Fri, 19 May 2017 13:11:05 +0000
Message-ID: <25912.c302698756@nixpkgs.nixlore.dev>
In-Reply-To: <25912@nixpkgs.nixlore.dev>
References: <25912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25912#issuecomment-302698756
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the version number is only used to determine where to obtain the files, but not the actual contents of the files. Given that the expected hash is still the one given in the fetchurl call in bitcoin.nix, it finds that the expected files have already been downloaded and will not download them again. If you garbage-collect and then try to build this overridden version it will likely fail, because the downloaded files will not match the hash given in the derivation. So you'll still want to override src and pass in the correct sha256 value.
