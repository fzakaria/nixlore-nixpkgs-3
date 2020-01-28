From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Tue, 28 Jan 2020 03:40:01 +0000
Message-ID: <78583.rc371596616@nixpkgs.nixlore.dev>
In-Reply-To: <78583.rc371044256@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.rc371044256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371596616
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
> @@ -445,6 +445,39 @@ users.users.me =
> [...]
> +     The <option>services.xserver.displayManager.auto</option> module has been removed.
> +     It was only intended for use in internal NixOS tests, and gave the false impression
> +     of it being a special display-manager when it's actually LightDM.
> +     Please use the <option>services.xserver.displayManager.lightdm.autoLogin</option> options instead,
> +     or any other display-manager in NixOS as they all support auto-login. If you used this module specifically
> +     because it permitted root auto-login you can override the lightdm-autologin pam module like:
> +<programlisting>
> +security.pam.services.lightdm-autologin.text = lib.mkForce ''

I actually tried to click on this link on the built note and it didn't work. Any ideas?
