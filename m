From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [don't merge] icedtea7: Update from 2.4.7 -> 2.5.2
Date: Mon, 01 Sep 2014 18:28:18 +0000
Message-ID: <3923.c54083939@nixpkgs.nixlore.dev>
In-Reply-To: <3923@nixpkgs.nixlore.dev>
References: <3923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3923#issuecomment-54083939
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use patchelf to --set-rpath, but it may be that some libs from the current jdk output are in fact needed in jre. Running ldd should discover most dependencies, so you can verify that (dlopened dependencies can't be found so easily).
