From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchs3: allow to name the derivation output
Date: Wed, 02 May 2018 12:26:04 +0000
Message-ID: <39823.c385960328@nixpkgs.nixlore.dev>
In-Reply-To: <39823@nixpkgs.nixlore.dev>
References: <39823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39823#issuecomment-385960328
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I successfully executed a command like:
```
$ nix-build -E 'let pkgs = import ./. {}; in pkgs.fetchs3 {s3url = "s3://xxx"; sha256="xxx"; region = "eu-central-1"; credentials = {access_key_id=xxx; secret_access_key=xxx;};}'  
```
