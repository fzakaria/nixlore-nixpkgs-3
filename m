From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening a shell with a python library should display a big warning
Date: Tue, 30 Oct 2018 20:27:48 +0000
Message-ID: <49396.c434457103@nixpkgs.nixlore.dev>
In-Reply-To: <49396@nixpkgs.nixlore.dev>
References: <49396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49396#issuecomment-434457103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  However, #792 does handle the case of different python2 versions.

That is not a solution. One can have two Python environments, with the same Python version. 

The essence of the problem you describe is that packages need to know whom they belong to (including which interpreter). Within a single derivation, we have no such mechanism. The "workaround" as you call it, is to group them together in another derivation (e.g. using `python.withPackages`), and use that entry point.
