From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcj fails to build pdftk
Date: Sat, 06 Jan 2018 21:07:40 +0000
Message-ID: <33509.c355776919@nixpkgs.nixlore.dev>
In-Reply-To: <33509@nixpkgs.nixlore.dev>
References: <33509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33509#issuecomment-355776919
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moving `gcj` to  `nativeBuildInputs` gets the "correct" g++ on the PATH first (namely the one from gcj that contains `gcj/cni.h`) and fixes the native build. However I'm totally unsure if that's the correct way to fix this (and why it would be needed now). Perhaps @Ericson2314 or @orivej have any insights?
