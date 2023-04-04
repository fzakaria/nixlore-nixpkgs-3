From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No SSL certificates in nix-shell --pure
Date: Tue, 04 Apr 2023 05:41:31 +0000
Message-ID: <66716.c1495375947@nixpkgs.nixlore.dev>
In-Reply-To: <66716@nixpkgs.nixlore.dev>
References: <66716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66716#issuecomment-1495375947
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux repro:

```
[nix-shell:~/github/NixOS/nixpkgs]$ curl https://google.com
curl: (77) error setting certificate file: /no-cert-file.crt
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1031-aws, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixpkgs-23.05pre469610.3364b5b117f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
