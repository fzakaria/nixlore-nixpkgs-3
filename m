From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-initrd: key sharing for encryption services
Date: Fri, 29 Apr 2022 23:04:01 +0000
Message-ID: <32279.c1113851840@nixpkgs.nixlore.dev>
In-Reply-To: <32279@nixpkgs.nixlore.dev>
References: <32279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1113851840
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is a workaround, with unevaluated security implications:
> 
> ```
> options.security.pam.services = with lib; mkOption {
>     type = types.loaOf (types.submodule {
>       config.text = mkDefault (mkAfter "session required pam_keyinit.so force revoke");
>     });
>   };
> ```

This issue and proposed solution seems related to https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-335964189
