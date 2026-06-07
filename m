From: "KeyZox71" <KeyZox71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] elk: 7.x -> 8.19.25 (elasticsearch, logstash, beats); drop journalbeat
Date: Sun, 07 Jun 2026 10:43:16 +0000
Message-ID: <525946.rc3369174584@nixpkgs.nixlore.dev>
In-Reply-To: <525946.rc3369169486@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev> <525946.rc3369169486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946#discussion_r3369174584
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260607104316.BQ2lxo5WxqOZn5EUmjf7_drX6C0FCYPfFQgiFv9z9JQ@z>

> diff --git a/nixos/modules/services/search/elasticsearch.nix b/nixos/modules/services/search/elasticsearch.nix
> @@ -11,16 +11,24 @@ let
> [...]
>      transport.port: ${toString cfg.tcp_port}
>  
> +    ${lib.optionalString es8 ''
> +      xpack.security.enabled: false
> +      xpack.security.enrollment.enabled: false
> +      xpack.security.http.ssl.enabled: false
> +      xpack.security.transport.ssl.enabled: false
> +    ''}

It can be a use full thing to have for testing but not in a production setup. You could add this as a toggle but definitly not as default.
Something like :
```nix
services.elasticsearch.disableAuth = true;
```
