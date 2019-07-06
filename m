From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guardian-agent: init at 0.7.2-beta
Date: Sat, 06 Jul 2019 22:47:51 +0000
Message-ID: <63898.rc300844223@nixpkgs.nixlore.dev>
In-Reply-To: <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
References: <63898@nixpkgs.nixlore.dev> <63898.patch.a02449824e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63898#discussion_r300844223
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/guardian-agent/default.nix b/pkgs/tools/networking/guardian-agent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +
> +  meta = with lib; {
> +    description = "Secure ssh-agent forwarding for Mosh and SSH";
> +    homepage = "https://github.com/StanfordSNR/guardian-agent";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ mmahut ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
