From: "lucasbclarke" <lucasbclarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mousam: package broken
Date: Sat, 26 Dec 2026 06:07:48 +0000
Message-ID: <606118.c8086218874@nixpkgs.nixlore.dev>
In-Reply-To: <606118@nixpkgs.nixlore.dev>
References: <606118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606118#issuecomment-8086218874
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GSETTINGS_SCHEMA_DIR can be set in your configuration.nix file as follows:

{ pkgs, ... }:

{
  environment.sessionVariables.GSETTINGS_SCHEMA_DIR =
    "${pkgs.mousam}/share/gsettings-schemas/mousam-${pkgs.mousam.version}/glib-2.0/schemas";
}

however, this may interfere with other gsettings applications as this is a global variable that overrides the schema directory location, so I would only do this temporarily.
