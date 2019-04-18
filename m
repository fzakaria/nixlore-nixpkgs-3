From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pantheon updates, etc.
Date: Thu, 18 Apr 2019 12:05:51 +0000
Message-ID: <59339.rc276633220@nixpkgs.nixlore.dev>
In-Reply-To: <59339.rc276418158@nixpkgs.nixlore.dev>
References: <59339@nixpkgs.nixlore.dev> <59339.rc276418158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59339#discussion_r276633220
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/hardcode-gsettings.patch b/pkgs/tools/networking/network-manager/hardcode-gsettings.patch
> @@ -0,0 +1,28 @@
> [...]
> +index 2e9daa23..940c1d6d 100644
> +--- a/src/wireless-security/eap-method.c
> ++++ b/src/wireless-security/eap-method.c
> +@@ -265,7 +265,10 @@ eap_method_ca_cert_ignore_get (EAPMethod *method, NMConnection *connection)
> + static GSettings *
> + _get_ca_ignore_settings (NMConnection *connection)
> + {
> ++	GSettingsSchemaSource *schema_source;

I'm going with https://github.com/NixOS/nixpkgs/commit/e1094c3408096d0b22d2e33c423c560942dccc9f
