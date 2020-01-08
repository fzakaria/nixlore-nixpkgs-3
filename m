From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trilium: has two desktop files
Date: Wed, 08 Jan 2020 00:42:22 +0000
Message-ID: <76567.c571838974@nixpkgs.nixlore.dev>
In-Reply-To: <76567@nixpkgs.nixlore.dev>
References: <76567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76567#issuecomment-571838974
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems they're trying to construct absolute paths from `ELECTRON_APP_ROOT_DIR` on a desktop file template and substitute those paths in https://github.com/zadam/trilium/blob/62650a4545299f546f7b5f3bffb671103e2071b7/src/services/app_icon.js#L51.
Weird, they do that and get around distributing a desktop file (and I think there's something to generate those in node). 

This does make it the intended function, and we just happen to ship with our own desktop file.
@matthewbauer It is a good report to send upstream.
