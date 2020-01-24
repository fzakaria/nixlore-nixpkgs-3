From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Merge pull request #78307 from blanky0230/nixos-tuxedo-keyboard
Date: Fri, 24 Jan 2020 23:17:31 +0000
Message-ID: <78307.rc370883032@nixpkgs.nixlore.dev>
In-Reply-To: <78307.patch.f2fea8894dae@nixpkgs.nixlore.dev>
References: <78307@nixpkgs.nixlore.dev> <78307.patch.f2fea8894dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78307#discussion_r370883032
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/tuxedo-keyboard.nix b/nixos/modules/hardware/tuxedo-keyboard.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +let 
> +  cfg = config.hardware.tuxedo-keyboard;
> +  tuxedo-keyboard = config.boot.kernelPackages.tuxedo-keyboard;
> +in
> +  {
> +    options.hardware.tuxedo-keyboard = {
> +      enable = mkOption {

```suggestion
      enable = mkEnableOption ''
          the tuxedo-keyboard driver.
          
          To configure the driver, pass the options to the <option>boot.kernelParams</option> configuration.
          There are several parameters you can change. It's best to check at the source code description which options are supported.
          You can find all the supported parameters at: <link xlink:href="https://github.com/tuxedocomputers/tuxedo-keyboard#kernelparam" />
          In order to use the <literal>custom</literal> lighting with the maximumg brightness and a color of <literal>0xff0a0a</literal> one would put pass <option>boot.kernelParams</option> like this:
          <programlisting>
          boot.kernelParams = [
           "tuxedo_keyboard.mode=0"
           "tuxedo_keyboard.brightness=255"
           "tuxedo_keyboard.color_left=0xff0a0a"
          ];
          </programlisting>
        '';
```
(Fix the formatting&indentation yourself, I'm too lazy to do that in awful github interface)
