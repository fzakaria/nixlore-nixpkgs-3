From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Fri, 22 Nov 2019 11:52:43 +0000
Message-ID: <73720.rc349560054@nixpkgs.nixlore.dev>
In-Reply-To: <73720@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#discussion_r349560054
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pgsidekick.nix b/nixos/tests/pgsidekick.nix
> @@ -0,0 +1,44 @@
> [...]
> +          RETURN NEW;
> +        END;
> +        $$ LANGUAGE plpgsql;
> +
> +        CREATE TRIGGER test_trg AFTER INSERT ON test FOR EACH ROW EXECUTE PROCEDURE new_row_notify();
> +      '';
> +    };
> +    systemd.services.listener = {

```suggestion
    
    systemd.services.listener = {
```
