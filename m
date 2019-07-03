From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 03 Jul 2019 05:23:30 +0000
Message-ID: <63589.rc299780638@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299226048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299780638
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +in {
> +  options = {
> +    services.mautrix-telegram = {
> +      enable = mkEnableOption "Mautrix-Telegram, a Matrix-Telegram hybrid puppeting/relaybot bridge";
> +
> +      config = mkOption rec {
> +        type = types.attrs;
> +        apply = recursiveUpdate default;

I changed the module accordingly.

It seems however that `mkDefault` doesn't play well with `toJSON`:

```nix
config.services.mautrix-telegram.config.logging = {
        version = 1;

        formatters.precise.format = "[%(levelname)s@%(name)s] %(message)s";

        handlers.console = {
          class = "logging.StreamHandler";
          formatter = "precise";
        };

        loggers = {
          mau.level = mkDefault "INFO";
          telethon.level = mkDefault "INFO";
          aiohttp.level = mkDefault "INFO";
        };

        root = {
          level = mkDefault "INFO";
          handlers = [ "console" ];
        };
};
```

`toJSON` generates:
```yaml
logging: {formatters: {precise: {format: '[%(levelname)s@%(name)s] %(message)s'}},
    handlers: {console: {class: logging.StreamHandler, formatter: precise}}, loggers: {
        aiohttp: {level: {_type: override, content: INFO, priority: 1000}}, mau: {
            level: {_type: override, content: INFO, priority: 1000}}, telethon: {
            level: {_type: override, content: INFO, priority: 1000}}}, root: {handlers: [
            console], level: {_type: override, content: INFO, priority: 1000}}, version: 1}
```

(note the unwanted `_type`, `content` and `priority` fields).
