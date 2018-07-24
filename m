From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice: theme is not applied & fonts are broken
Date: Tue, 24 Jul 2018 17:31:55 +0000
Message-ID: <43801.c407488273@nixpkgs.nixlore.dev>
In-Reply-To: <43801@nixpkgs.nixlore.dev>
References: <43801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43801#issuecomment-407488273
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/95a819c0026a7a3c0dd2099e1c53fea95430c505/pkgs/applications/office/libreoffice/wrapper.sh#L3 seems to be the issue. Maybe we could add an optional thing (I don't know what they're called; something like `nix-shell -p "libreoffice.override{vclPlugin=\"kde4\"}"`), because right now the actual value is `gen`, which stands for "generic".
