From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta: fails to run due to missing libgtk-3.so.0
Date: Sat, 08 Jul 2017 19:59:15 +0000
Message-ID: <27241.c313877837@nixpkgs.nixlore.dev>
In-Reply-To: <27241@nixpkgs.nixlore.dev>
References: <27241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27241#issuecomment-313877837
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is likely in https://github.com/NixOS/nixpkgs/blob/39fd9444020e2de89514db9297b27a57a9369eac/pkgs/applications/networking/browsers/google-chrome/default.nix#L48

and 

https://github.com/NixOS/nixpkgs/blob/39fd9444020e2de89514db9297b27a57a9369eac/pkgs/applications/networking/browsers/google-chrome/default.nix#L49

The version comparison is perhaps broken.
