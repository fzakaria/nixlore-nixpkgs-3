From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Fri, 20 Apr 2018 17:42:49 +0000
Message-ID: <38918.c383170844@nixpkgs.nixlore.dev>
In-Reply-To: <38918@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#issuecomment-383170844
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens No, no, there is no perl dependencies removal, there is move of gitweb part of git into a separate package. This will allow to modify gitweb without touching git package every time, because otherwise it leads to mass rebuild.
Skin is disabled by default. It enabled only when user set `services.gitweb.gitwebTheme = true`.
