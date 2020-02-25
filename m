From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 15:25:04 +0000
Message-ID: <80931.rc383949177@nixpkgs.nixlore.dev>
In-Reply-To: <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.patch.25300d75be23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383949177
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    install -Dm644 ../etc/default/smartdns $out/etc/default/smartdns
> +    install -Dm755 smartdns $out/bin/smartdns
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description =
> +      " A local DNS server to obtain the fastest website IP for the best Internet experience";

```suggestion
      "A local DNS server to obtain the fastest website IP for the best Internet experience";
```
