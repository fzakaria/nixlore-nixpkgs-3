From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Suggestion] State of the Erlang ecosystem in NixOS
Date: Tue, 19 Mar 2019 16:24:03 +0000
Message-ID: <53834.c474455133@nixpkgs.nixlore.dev>
In-Reply-To: <53834@nixpkgs.nixlore.dev>
References: <53834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53834#issuecomment-474455133
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. #57909 actually has my changes. If you use my tool to generate a nix file, you can build using

    nix-build --expr 'with import <nixpkgs> { }; callPackage ./. { }' -I nixpkgs=/path/to/nixpkgs
