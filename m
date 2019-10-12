From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lokinet: init at 0.8.1 // loki-mq: init at 1.2.2
Date: Sat, 12 Oct 2019 21:04:12 +0000
Message-ID: <69175.rc334253341@nixpkgs.nixlore.dev>
In-Reply-To: <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
References: <69175@nixpkgs.nixlore.dev> <69175.patch.e1fcb81f2c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69175#discussion_r334253341
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,219 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      services.lokinet = {
> +        description = "lokinet";
> +        after = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        preStart = "${pkgs.curl}/bin/curl https://seed.lokinet.org/bootstrap.signed -o ${dataDir}/bootstrap.signed";

```
preStart = ''
  cp -f ${configFile} $STATE_DIRECTORY/lokinet.ini
  cp -f ${snappFile} $STATE_DIRECTORY/snapp-example.ini
  ${pkgs.curl}/bin/curl https://seed.lokinet.org/bootstrap.signed > ${dataDir}/bootstrap.signed
'';
```
You can't use `tmpfiles.d` with `DynamicUser` as the user won't exist when `tmpfiles.d` runs. When your `lokinet` service starts it sees an existing directory that it knows wasn't previously managed by `DynamicUser` mechanisms, it also sees a wonky user ownership as the `lokinet` user doesn't properly exist when the directory was created... which leads to the error you saw.

Fortunately specifying `StateDirectory` takes care of directory creation for you, so you don't actually need `tmpfiles.d`.

**Note:** I don't think `curl` overwrites by default, but I haven't checked that so I switched the code to overwrite. If passing `-o` to `curl` does overwrite feel free to ignore that suggestion.
