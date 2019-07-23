From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostgreSQL extension packaging could be improved
Date: Tue, 23 Jul 2019 09:22:46 +0000
Message-ID: <38616.c514128647@nixpkgs.nixlore.dev>
In-Reply-To: <38616@nixpkgs.nixlore.dev>
References: <38616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38616#issuecomment-514128647
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this, as it's possible now to
```
services.postgresql.extraPlugins = with config.services.postgresql.package.pkgs; [
   pg_repack
   postgis
   ...
];
```
