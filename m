From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme-client: init at 0.1.6
Date: Thu, 18 Jan 2018 07:19:08 +0000
Message-ID: <33996.rc162264460@nixpkgs.nixlore.dev>
In-Reply-To: <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
References: <33996@nixpkgs.nixlore.dev> <33996.patch.179452154b4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33996#discussion_r162264460
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv
> +, apple_sdk

Given that this attribute is only required on Darwin, it could be optional:

```
, apple_sdk ? null
```
