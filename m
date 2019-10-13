From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUPS Printers not found in GTK applications
Date: Sun, 13 Oct 2019 23:56:56 +0000
Message-ID: <69559.c541471945@nixpkgs.nixlore.dev>
In-Reply-To: <69559@nixpkgs.nixlore.dev>
References: <69559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69559#issuecomment-541471945
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it turns out we were setting environment variables completely unnecessarily.
I've unset them in https://github.com/NixOS/nixpkgs/commit/dd050270c78a0e214ed7cb9e25bae43b45406473, as I forgot we had a patch to gtk2 for themes.
Can someone verify this fixes this issue? If `GTK_EXE_PREFIX` isn't set it should just try to load the printer module from gtk's compiled prefix.
