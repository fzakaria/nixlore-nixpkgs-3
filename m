From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 18:35:15 +0000
Message-ID: <63821.rc297810565@nixpkgs.nixlore.dev>
In-Reply-To: <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.patch.34709cb7b7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297810565
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  hardeningEnable = [ "pie" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ntpsec.org/;
> +    description = "A secure, hardened, and improved implementation of Network Time Protocol derived from NTP Classic";
> +    license = {

You can list many
```suggestion
    license = with licenses; [ bsd2 bsd3 mit ];
```
for completeness, you can add the ntp license, if you want.
