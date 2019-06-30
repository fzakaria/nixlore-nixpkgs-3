From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sun, 30 Jun 2019 10:48:52 +0000
Message-ID: <63916.c507026373@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#issuecomment-507026373
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good! That simplifies the code nicely. Providing sane defaults is almost always the right choice as the less the user has to configure the better. A few suggestions if you go this route.

Instead of setting a default value for `config` you could do this inside the module implementation instead:
```
services.synapse-bt.config.disk = mapAttrs (name: mkDefault) {
  session = "${stateDirectory}/session";
  directory = "${stateDirectory}/downloads";
};
```
The benefit here is that your default disk options are merged with any user provided disk options.

You can omit your `mkdir` calls like so:
```
StateDirectory = [ "synapse-bt" ] ++ optional (hasAttrByPath ... && ==) cfg.config.disk.session ++ optional (hasAttrByPath ... && ==) cfg.config.disk.directory;
```

I would suggest that `RuntimeDirectory` might be a more appropriate location for your generated configuration file as it will be cleaned up after every service run.
