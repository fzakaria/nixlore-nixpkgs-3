From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: do strip, with proper fix
Date: Tue, 30 Aug 2016 21:38:21 +0000
Message-ID: <18132.c243589735@nixpkgs.nixlore.dev>
In-Reply-To: <18132@nixpkgs.nixlore.dev>
References: <18132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18132#issuecomment-243589735
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, there may be a better fix than this one. The issue resides with the rpath of the executables containing the build path as their first element. When shrinking, that element is kept and the expected /nix/store location removed. I like this solution as it is very straightforward :-).
