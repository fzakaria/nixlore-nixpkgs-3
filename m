From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesomewm: LD_LIBRARY_PATH handed down to Subprocesses
Date: Wed, 20 Dec 2017 15:59:59 +0000
Message-ID: <14164.c353103276@nixpkgs.nixlore.dev>
In-Reply-To: <14164@nixpkgs.nixlore.dev>
References: <14164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14164#issuecomment-353103276
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, but it seems very likely that for `dlopen` only R(UN)PATH of the _original_ executable is considered.  (The `dlopen` call will hardly be trying to find which part of code called it.)
