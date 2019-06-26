From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 21:08:34 +0000
Message-ID: <63821.rc297867638@nixpkgs.nixlore.dev>
In-Reply-To: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297867638
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  hardeningEnable = [ "pie" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ntpsec.org/;
> +    description = "A secure, hardened, and improved implementation of Network Time Protocol derived from NTP Classic";
> +    license = with licenses; [ cc-by-40 bsd2 bsd3 mit ntp ];
> +    maintainers = [ maintainers.georgyo ];
> +    platforms = platforms.linux;

If the platform is Linux only, do you have to do the checks and optional expressions for Linux?
