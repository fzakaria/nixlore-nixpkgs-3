From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine fails to execute 64bit binaries
Date: Fri, 25 Aug 2017 08:46:03 +0000
Message-ID: <28486.c324859956@nixpkgs.nixlore.dev>
In-Reply-To: <28486@nixpkgs.nixlore.dev>
References: <28486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28486#issuecomment-324859956
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this exact same issue, in regards to the it telling me the wrapper is not an ELF binary so it can't load it. From inspecting the wine nix expressions, it appears to be something to do with the use of makeWrapper. Perhaps something to do with wrapping both a 32-bit executable and a 64-bit executable using the same makeWrapper?

Relevant lines:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/emulators/wine/base.nix#L95

I currently work around this by overriding my wineWow derivation to set 'gstreamerSupport = false;'

example here:
https://github.com/MP2E/nix-projects/blob/master/nixpkgs-config/config.nix#L147
