From: "Mirroregg123" <Mirroregg123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Solr trys to create own log-folder in the store
Date: Wed, 04 Mar 2020 16:00:27 +0000
Message-ID: <81732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81732
X-GitHub-Login: Mirroregg123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I just installed solr and tried to start it with
`solr start`
it results in the following error 
`ERROR: Logs directory /nix/store/h4ign4lplc6l9nw6jrdk6zz57ijkilsl-solr-8.3.0/server/logs could not be created. Exiting`

## Technical details

I have the following system settings
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 19.09.2036.c49da6435f3 (Loris)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2036.c49da6435f3"`
 - channels(melr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
and the following written in my configuration.nix
```
  services.solr = {
    enable = true;
    stateDir = "/var/lib/solr";
    port = 5555;
  };
```

When I have a look at the solar.service, I find also the following
```
Environment="SOLR_HOME=/var/lib/solr/data"
Environment="SOLR_LOGS_DIR=/var/lib/solr/logs"
Environment="SOLR_PORT=5555"
```

After typing the configuration the configuration.nix and rebuilding the system, the folder `/var/lib/solr` was created successfully

## Question

Can anyone tell me, where my misstake is?
I also tried the examples on [https://lucene.apache.org/solr/guide/8_4/solr-tutorial.html](url)
The error is always the same.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81732
