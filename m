From: "x42" <x42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: it seems jack1 cannot be used
Date: Tue, 24 Nov 2015 13:25:04 +0000
Message-ID: <11079.c159266480@nixpkgs.nixlore.dev>
In-Reply-To: <11079@nixpkgs.nixlore.dev>
References: <11079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11079#issuecomment-159266480
X-GitHub-Login: x42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS. another explanation is that  the jack application is statically linked against libjack (don't ever do that) or that jack clients use different versions of libjack (more likley on NixOS).  There must always only be one libjack.so around on a system and that lib must used by all applications.  You cannot mix different libjack.so.
