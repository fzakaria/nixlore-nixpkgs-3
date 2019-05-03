From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 03 May 2019 23:26:32 +0000
Message-ID: <60151.rc280955107@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r280955107
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "matrix-synapse.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mautrix-telegram";
> +        ExecStart = ''
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"

Here the default.nix file system : 
```
{ lib, python3, mautrix-telegram }:    
    
with python3.pkgs;    
    
buildPythonPackage rec {    
  pname = "mautrix-telegram";    
  version = "0.5.1";    
    
  src = fetchPypi {    
    inherit pname version;    
    sha256 = "51951845e52c4ca5410e0f4a51d99014dd6df2fcedfca8b7241e045359cbf112";    
  };    
        
  postPatch = ''    
    sed -i -e '/alembic>/d' setup.py    
  '';    
    
  propagatedBuildInputs = [    
    Mako    
    aiohttp    
    mautrix-appservice    
    sqlalchemy    
    CommonMark    
    ruamel_yaml    
    future-fstrings    
    python_magic    
    telethon    
    telethon-session-sqlalchemy    
    pillow    
    lxml    
  ];    
    
  # `alembic` (a database migration tool) is only needed for the initial setup,    
  # and not needed during the actual runtime. However `alembic` requires `mautrix-telegram`    
  # in its environment to create a database schema from all models.    
  #    
  # Hence we need to patch away `alembic` from `mautrix-telegram` and create an `alembic`    
  # which has `mautrix-telegram` in its environment.    
  passthru.alembic = alembic.overrideAttrs (old: {    
    propagatedBuildInputs = old.propagatedBuildInputs ++ [    
      mautrix-telegram    
    ];    
  });    
    
  checkInputs = [     pytest
    pytestrunner
    pytest-mock
    pytest-asyncio
  ];

  meta = with lib; {
    homepage = https://github.com/tulir/mautrix-telegram;
    description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ nyanloutre ma27 ];
  };
}

```

My config : 
```
    pytest
    pytestrunner
    pytest-mock
    pytest-asyncio
  ];

  meta = with lib; {
    homepage = https://github.com/tulir/mautrix-telegram;
    description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ nyanloutre ma27 ];
  };
}
    pytest
    pytestrunner
    pytest-mock
    pytest-asyncio
  ];

  meta = with lib; {
    homepage = https://github.com/tulir/mautrix-telegram;
    description = "A Matrix-Telegram hybrid puppeting/relaybot bridge";
    license = licenses.agpl3Plus;
    maintainers = with maintainers; [ nyanloutre ma27 ];
  };
}

```
