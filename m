From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq native_compute not working under NixOS
Date: Tue, 06 Feb 2018 12:52:32 +0000
Message-ID: <34657.c363412946@nixpkgs.nixlore.dev>
In-Reply-To: <34657@nixpkgs.nixlore.dev>
References: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657#issuecomment-363412946
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. In the nix-shell it uses coq version 8.6.1 and is missing `ocamlfind` (seems to be looking for it in path). In my local installation from unstable it seems to find `ocamlfind` but then fails because some file in `tmp` is missing. 
This is interresting because at compile time it saves the paths of its executable which (at least in my installation) contains the correct paths in the nix store.
