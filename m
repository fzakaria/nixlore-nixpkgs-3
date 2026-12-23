From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 3.2.0 -> 3.3.0
Date: Wed, 23 Dec 2026 15:09:30 +0000
Message-ID: <606309.rc5034433173@nixpkgs.nixlore.dev>
In-Reply-To: <606309.rc5033334532@nixpkgs.nixlore.dev>
References: <606309@nixpkgs.nixlore.dev> <606309.rc5033334532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606309#discussion_r5034433173
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -37,6 +40,10 @@ buildGoModule (finalAttrs: {
>      cp -r ${finalAttrs.frontend}/lib/pocket-id-frontend/dist frontend/dist
>    '';
>  
> +  preCheck = ''
> +    unset subPackages
> +  '';

If you don't unset `subPackages`, no tests are actually run:

```
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
?       github.com/pocket-id/pocket-id/backend/cmd      [no test files]
```

compared with:
```
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
ok      github.com/pocket-id/pocket-id/backend/frontend 0.063s
ok      github.com/pocket-id/pocket-id/backend/internal/api     0.273s
ok      github.com/pocket-id/pocket-id/backend/internal/apikey  0.112s
ok      github.com/pocket-id/pocket-id/backend/internal/appassets       0.116s
ok      github.com/pocket-id/pocket-id/backend/internal/appconfig       0.573s
ok      github.com/pocket-id/pocket-id/backend/internal/apperror        0.007s
ok      github.com/pocket-id/pocket-id/backend/internal/auditlogs       1.905s
ok      github.com/pocket-id/pocket-id/backend/internal/authz   0.040s
ok      github.com/pocket-id/pocket-id/backend/internal/backchannellogout       3.581s
ok      github.com/pocket-id/pocket-id/backend/internal/background      0.078s
ok      github.com/pocket-id/pocket-id/backend/internal/backup  0.320s
ok      github.com/pocket-id/pocket-id/backend/internal/bootstrap       2.626s
ok      github.com/pocket-id/pocket-id/backend/internal/claimmappingpolicy      0.164s
ok      github.com/pocket-id/pocket-id/backend/internal/cmds    8.721s
ok      github.com/pocket-id/pocket-id/backend/internal/common  0.033s
ok      github.com/pocket-id/pocket-id/backend/internal/customclaims    0.110s
?       github.com/pocket-id/pocket-id/backend/internal/devicelogin     [no test files]
ok      github.com/pocket-id/pocket-id/backend/internal/dto     0.037s
ok      github.com/pocket-id/pocket-id/backend/internal/email   0.142s
ok      github.com/pocket-id/pocket-id/backend/internal/emailverification       0.402s
ok      github.com/pocket-id/pocket-id/backend/internal/environment     0.044s
ok      github.com/pocket-id/pocket-id/backend/internal/feature 0.073s
ok      github.com/pocket-id/pocket-id/backend/internal/geolite 8.405s
ok      github.com/pocket-id/pocket-id/backend/internal/httpserver      0.036s
ok      github.com/pocket-id/pocket-id/backend/internal/i18n    0.007s
ok      github.com/pocket-id/pocket-id/backend/internal/instanceid      0.201s
ok      github.com/pocket-id/pocket-id/backend/internal/internaltoken   0.049s
ok      github.com/pocket-id/pocket-id/backend/internal/iplocation      0.011s
ok      github.com/pocket-id/pocket-id/backend/internal/ldapsync        5.461s
ok      github.com/pocket-id/pocket-id/backend/internal/logopreset      0.038s
ok      github.com/pocket-id/pocket-id/backend/internal/mcp     0.051s
ok      github.com/pocket-id/pocket-id/backend/internal/middleware      0.152s
ok      github.com/pocket-id/pocket-id/backend/internal/model/types     0.010s
ok      github.com/pocket-id/pocket-id/backend/internal/oidc    5.783s
ok      github.com/pocket-id/pocket-id/backend/internal/onetimeaccess   0.330s
ok      github.com/pocket-id/pocket-id/backend/internal/openapi 0.043s
ok      github.com/pocket-id/pocket-id/backend/internal/outbound        0.050s
ok      github.com/pocket-id/pocket-id/backend/internal/scimsync        7.398s
ok      github.com/pocket-id/pocket-id/backend/internal/session 7.535s
ok      github.com/pocket-id/pocket-id/backend/internal/signingkey      9.994s
ok      github.com/pocket-id/pocket-id/backend/internal/storage 0.048s
ok      github.com/pocket-id/pocket-id/backend/internal/tracing 0.017s
ok      github.com/pocket-id/pocket-id/backend/internal/usergroups      0.474s
ok      github.com/pocket-id/pocket-id/backend/internal/users   0.529s
ok      github.com/pocket-id/pocket-id/backend/internal/usersignup      0.392s
ok      github.com/pocket-id/pocket-id/backend/internal/utils   0.151s
ok      github.com/pocket-id/pocket-id/backend/internal/utils/cookie    0.010s
ok      github.com/pocket-id/pocket-id/backend/internal/utils/crypto    0.007s
ok      github.com/pocket-id/pocket-id/backend/internal/utils/image     0.045s
ok      github.com/pocket-id/pocket-id/backend/internal/utils/jwk       3.226s
ok      github.com/pocket-id/pocket-id/backend/internal/version 0.018s
ok      github.com/pocket-id/pocket-id/backend/internal/webauthn        0.242s
ok      github.com/pocket-id/pocket-id/backend/resources        0.008s
checkPhase completed in 3 minutes 55 seconds
```
