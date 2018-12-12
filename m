From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Wed, 12 Dec 2018 16:18:30 +0000
Message-ID: <51566.c446646934@nixpkgs.nixlore.dev>
In-Reply-To: <51566@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#issuecomment-446646934
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even this part 
```
          ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess==false)
               "account sufficient ${pkgs.sssd}/lib/security/pam_sss.so"}
           ${optionalString (config.services.sssd.enable && cfg.sssdStrictAccess)
              "account [default=bad success=ok user_unknown=ignore] ${pkgs.sssd}/lib/security/pam_sss.so"}
```
it should not be sufficient. I would suggest removing the `sssdStrictAccess` option and swapping sufficient with this ` [default=bad success=ok user_unknown=ignore] ` .
