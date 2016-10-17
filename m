From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Pass required --report-stats opt
Date: Mon, 17 Oct 2016 21:47:55 +0000
Message-ID: <19591.c254344484@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591#issuecomment-254344484
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith there's some kind of chicken and egg problem here.  After reverting this commit (with no configuration but `services.matrix-synapse.enable = true;` and having removed `/var/lib/matrix-synapse`) I get the following:

```
$ systemctl status matrix-synapse
● matrix-synapse.service
   Loaded: loaded (/nix/store/mlcvpz52fg5vmhfyhp63zjz4cby8r9p7-unit-matrix-synapse.service/matrix-synapse.service; bad; vendor pres
   Active: failed (Result: exit-code) since Tue 2016-10-18 07:30:53 ACDT; 1s ago
  Process: 3775 ExecStart=/nix/store/q8fq3g23nk7m3wlicp7hxw5fl18rwfwb-matrix-synapse-0.18.0/bin/homeserver --config-path /nix/store
  Process: 3771 ExecStartPre=/nix/store/7mlvidhssxhmsjmxvsq3rkn87hj01hc3-unit-script/bin/matrix-synapse-pre-start (code=exited, sta
 Main PID: 3775 (code=exited, status=1/FAILURE)

Oct 18 07:30:52 ayanami systemd[1]: Starting matrix-synapse.service...
Oct 18 07:30:52 ayanami systemd[1]: Started matrix-synapse.service.
Oct 18 07:30:53 ayanami homeserver[3775]: File /var/lib/matrix-synapse/homeserver.tls.crt config for tls_certificate doesn't exist.
Oct 18 07:30:53 ayanami systemd[1]: matrix-synapse.service: Main process exited, code=exited, status=1/FAILURE
Oct 18 07:30:53 ayanami systemd[1]: matrix-synapse.service: Unit entered failed state.
Oct 18 07:30:53 ayanami systemd[1]: matrix-synapse.service: Failed with result 'exit-code'.
```

Even though the default path for the certificate and keys that we're writing to the configuration file is their default location, it looks like synapse it's choking because it's trying to read them when parsing the configuration file - before `--generate-keys` is even run.

So no, the configuration file is not being read correctly.

The confusion is because I ran this command after the fact, which requires that option:

```
$ /nix/store/...-matrix-synapse-0.18.0/bin/homeserver --config-path /nix/store/...-homeserver.yaml --keys-directory /var/lib/matrix-synapse/ --generate-config --report-stats no
Config file '/nix/store/...-homeserver.yaml' already exists. Generating any missing key files.
```

This is suggested [here](https://github.com/matrix-org/synapse/blob/9bba6ebaa903a81cd94fada114aa71e20b685adb/synapse/config/_base.py#L94-L98), which actually generates the key files.

Removing the explicit key locations from the configuration file when they are unset in our config doesn't help, because `--keys-directory` [only works when the path is set explicitly](https://github.com/matrix-org/synapse/blob/9bba6ebaa903a81cd94fada114aa71e20b685adb/synapse/config/_base.py#L172-L178) and now it's looking in `/nix/store/`:

```
$ systemctl status matrix-synapse                                                                   
● matrix-synapse.service
   Loaded: loaded (/nix/store/zjxmg5jkq03xqpawhirbbg8f32nk77jw-unit-matrix-synapse.service/matrix-synapse.service; bad; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2016-10-18 07:54:37 ACDT; 4min 6s ago
  Process: 19214 ExecStart=/nix/store/q8fq3g23nk7m3wlicp7hxw5fl18rwfwb-matrix-synapse-0.18.0/bin/homeserver --config-path /nix/store/jq8rm1ld2hkhr30cwmislwzva0f4apfx-homeserver.yaml (code=exited, status=1/FAILURE)
  Process: 19210 ExecStartPre=/nix/store/rf2blfa4d0kmyd3p3c31rzg96k3p5wyb-unit-script/bin/matrix-synapse-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 19214 (code=exited, status=1/FAILURE)

Oct 18 07:54:36 ayanami systemd[1]: Starting matrix-synapse.service...
Oct 18 07:54:36 ayanami systemd[1]: Started matrix-synapse.service.
Oct 18 07:54:37 ayanami homeserver[19214]: File /nix/store/example.com.tls.crt config for tls_certificate doesn't exist. Try running again with --generate-config
Oct 18 07:54:37 ayanami systemd[1]: matrix-synapse.service: Main process exited, code=exited, status=1/FAILURE
Oct 18 07:54:37 ayanami systemd[1]: matrix-synapse.service: Unit entered failed state.
Oct 18 07:54:37 ayanami systemd[1]: matrix-synapse.service: Failed with result 'exit-code'.
```

I'm out of time for now, will come back to this later.  If you have time, please have a go at running this service with just `services.matrix-synapse.enable = true;`, it sounds like you know more about this space than I do!
