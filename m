From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: update to v3.14.10
Date: Mon, 03 Nov 2014 13:32:45 +0000
Message-ID: <4693.c61477145@nixpkgs.nixlore.dev>
In-Reply-To: <4693@nixpkgs.nixlore.dev>
References: <4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4693#issuecomment-61477145
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse Is the problem with 3.14.4 just that it didn't have support for your printer yet? Or was you printer supported by that release and it just didn't work in NixOS?

I don't know of any way to test the binary blob in isolation. The only way I know to test it is to `nixos-rebuild switch`, restart CUPS, and try to print a test page.

Let me tell you about the problem I was having with 3.14.6, because it's at least part of the problem here. The entire `hplip` system, except the binary blob, is just a Python library and some associated scripts. It _was_ actually easy to package because Python is so well supported in Nixpkgs. We just needed to wrap HP's scripts, and Nixpkgs has a hook for that. In 3.14.6, HP started shipping some parts of the library that aren't scripts with their executable bit set. The Nixpkgs Python wrapper looks at the executable bit when it decides what is a script that needs to be wrapped, and what shouldn't be wrapped. With the executable bit set on files that aren't scripts, the wrapper was mangling parts of HP's library. To fix this, we need to go through all the files and decide which are scripts and which are library parts. In 3.14.6, the problem only affected the parts of the library that load the binary blob, but based on your error message, it looks like the problem may have spread.
