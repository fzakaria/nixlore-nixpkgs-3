From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-dns: init at 0.8
Date: Fri, 17 Apr 2020 17:55:35 +0000
Message-ID: <83474.rc410381219@nixpkgs.nixlore.dev>
In-Reply-To: <83474@nixpkgs.nixlore.dev>
References: <83474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83474#discussion_r410381219
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
> @@ -208,9 +202,9 @@ in import ./make-test-python.nix {
>            webserver.succeed(
>                "/run/current-system/specialisation/dns-01/bin/switch-to-configuration test"
>            )
> -          webserver.wait_for_unit("acme-finished-example.com.target")
> +          webserver.wait_for_unit("acme-finished-example.test.target")
>            client.succeed(
> -              "curl --cacert /tmp/ca.crt https://c.example.com/ | grep -qF 'hello world'"
> +              "curl --cacert /tmp/ca.crt https://c.example.test/ | grep -qF 'hello world'"

Given we now have 

```

  security.pki.certificateFiles = [ acme-ca ];
}
```

shouldn't we be able to remove these `--cacert /tmp/ca.crt` calls? If not, why not?
