From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.sqlsrv: 5.8.0 -> 5.8.1
Date: Wed, 15 Apr 2020 18:17:16 +0000
Message-ID: <85319.c614198755@nixpkgs.nixlore.dev>
In-Reply-To: <85319@nixpkgs.nixlore.dev>
References: <85319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85319#issuecomment-614198755
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pdo_sqlsrv` needs the `pdo` extension, so php refuse to build it without it :slightly_smiling_face: 

Try:
```
nix-build -E 'with import ~/nixpkgs {}; php.withExtensions (e: [ e.pdo e.pdo_sqlsrv ])'
```
