From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hhvm: fix build
Date: Wed, 30 Aug 2017 19:48:26 +0000
Message-ID: <28695.c326099193@nixpkgs.nixlore.dev>
In-Reply-To: <28695@nixpkgs.nixlore.dev>
References: <28695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28695#issuecomment-326099193
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin I haven't looked into substituting nixpkgs libraries in place of the bundled ones. In the specific case of re2 ours appears to be ~ 2 years behind the version bundled with hhvm:

- https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/pkgs/development/libraries/re2/default.nix#L5
- https://github.com/google/re2/tree/718df09610fee584c9038d8d519697e507e09c9b

I haven't tried but I suspect it would require some more work beyond convincing the build system to use nipxkgs re2.
