From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 23:27:03 +0000
Message-ID: <52988.rc277184937@nixpkgs.nixlore.dev>
In-Reply-To: <52988.rc277167723@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev> <52988.rc277167723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#discussion_r277184937
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +      Mac OS X and UEFI shell.
> +    '';
> +    license = licenses.gpl2;
> +    homepage = https://github.com/chipsec/chipsec;
> +    maintainers = with maintainers; [ johnazoidberg ];
> +    # This package description is currently only able to build the Linux driver.
> +    # But the other functionality should work on all x86 platforms.
> +    platforms = [ "x86_64-linux" ] ++ lib.optional (isNull kernel) "x86_64-darwin";

You're right. That does make the most sense.
