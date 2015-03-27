From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg doesn't build on Darwin
Date: Fri, 27 Mar 2015 01:04:42 +0000
Message-ID: <7013.c86778249@nixpkgs.nixlore.dev>
In-Reply-To: <7013@nixpkgs.nixlore.dev>
References: <7013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7013#issuecomment-86778249
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Normally if a dependency isn't available for a given platform (not supported or just fails to build) it will return null

Also, not sure whether you meant it this way, but for any readers who may be confused by it: if something doesn't build on your platform, nix won't magically return null for its derivation. You'll just get an error. Some people have taken additional steps to ensure that certain attributes have null values on certain platforms, but derivations either return a proper completed derivation or fail and return nothing.
