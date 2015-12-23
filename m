From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG 2 compatability issue
Date: Wed, 23 Dec 2015 22:15:11 +0000
Message-ID: <11912.c167000818@nixpkgs.nixlore.dev>
In-Reply-To: <11912@nixpkgs.nixlore.dev>
References: <11912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11912#issuecomment-167000818
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat as far as I can tell @Nekroze is saying that the gpg2 package isn't internally consistent. The package bundles a `gpg2` binary but also comes with a script that expects a `gpg` binary.

@Nekroze in general, we patch scripts like that to refer to absolute store paths rather than utilities from the `PATH`. That's probably what is needed here.
