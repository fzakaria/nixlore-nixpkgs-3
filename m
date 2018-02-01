From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: compute extraComponents from config
Date: Thu, 01 Feb 2018 15:58:01 +0000
Message-ID: <34494.rc165400118@nixpkgs.nixlore.dev>
In-Reply-To: <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
References: <34494@nixpkgs.nixlore.dev> <34494.patch.78c2ca326e43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34494#discussion_r165400118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -0,0 +1,428 @@
> +# Generated from parse-requirements.py

When should this file be regenerated? On every package update? You may want to note it in a comment in the `default.nix`. Also, you could include in this file the version it was generated from. Then, when importing this file, you can assert its the same as the home-assistant version that is used in the derivation. Easy check.
