From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange issue with multiple outputs on gfortran (and maybe others?) in Darwin
Date: Wed, 22 Mar 2017 12:42:23 +0000
Message-ID: <24197.c288386651@nixpkgs.nixlore.dev>
In-Reply-To: <24197@nixpkgs.nixlore.dev>
References: <24197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24197#issuecomment-288386651
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now I feel silly for not noticing the builder.sh 😄 I saw the giant `gcc` expression and assumed the builder was inside the file without actually reading it.

Anyway yes that seems wrong, and `moveToOutput "lib/*.dylib" "$lib"` seems like the right fix. Unfortunately it'll cause a mass rebuild on Linux 😦 are you saying you'd prefer a different way to do it?
