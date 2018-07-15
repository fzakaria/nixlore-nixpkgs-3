From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updating flatpak breaks already installed flatpaks
Date: Sun, 15 Jul 2018 20:16:36 +0000
Message-ID: <43581.c405115284@nixpkgs.nixlore.dev>
In-Reply-To: <43581@nixpkgs.nixlore.dev>
References: <43581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43581#issuecomment-405115284
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a fun thing. I think we cannot solve this any other way than patching the generator to use `/usr/bin/env`. At least for the interactively installed packages, which will be the majority even if we implement the declarative installation (https://github.com/NixOS/nixpkgs/issues/30336).
