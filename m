From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 12:21:11 +0000
Message-ID: <82461.rc392194557@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392178468@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392194557
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -93,7 +93,10 @@ rec {
>              res set._definedNames
>          else
>            res;
> -      result = { inherit options config; };
> +      result = {
> +        inherit options;
> +        config = removeAttrs config [ "_module" ];

Without this change:
```
$ nix-instantiate --eval -A lib.maintainers.infinisil --strict --json | jq
{
  "_module": {
    "args": {},
    "check": true
  },
  "email": "contact@infinisil.com",
  "github": "infinisil",
  "githubId": 20525370,
  "keys": [
    {
      "_module": {
        "args": {
          "name": "[definition 1-entry 1]"
        },
        "check": true
      },
      "fingerprint": "6C2B 55D4 4E04 8266 6B7D  DA1A 422E 9EDA E015 7170",
      "longkeyid": "rsa4096/0x422E9EDAE0157170"
    }
  ],
  "name": "Silvan Mosberger"
}
```

I'd have to filter out all occurrences of `_module` manually otherwise. As far as I know `_module` is only used for the module system internally.

How do you use this for debugging?
