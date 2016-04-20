From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip: File format not recognized
Date: Wed, 20 Apr 2016 15:26:44 +0000
Message-ID: <14842.c212477495@nixpkgs.nixlore.dev>
In-Reply-To: <14842@nixpkgs.nixlore.dev>
References: <14842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14842#issuecomment-212477495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closely related to #5447. The current strategy is to run strip on _every_ file from a directory list and ignore the errors. Perhaps we should use stdenv's `isELF` function, though that still shouldn't detect *.a and maybe other strippable stuff.
