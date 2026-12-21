From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 02:08:50 +0000
Message-ID: <605296.rc4996296082@nixpkgs.nixlore.dev>
In-Reply-To: <605296.patch.de094c8b49df@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev> <605296.patch.de094c8b49df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#discussion_r4996296082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221020850.9bnk31owKWDmbuGOR6V2E_avBcLcKNAESTHNNeqAsj4@z>

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -255,6 +255,19 @@ in
>          default = [ ];
>          description = "Any extra command-line flags to pass to the Gotenberg service.";
>        };
> +
> +      restrictNetwork = mkOption {

Gotenberg can be used together with chromium to convert web pages or mails to PDFs which is a substantial feature of it. It also has many other options to restrict how it uses internet, so this is more like a bit of feature creep that duplicates already existing upstream options. https://gotenberg.dev/docs/operate/outbound
