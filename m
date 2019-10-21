From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Mon, 21 Oct 2019 09:39:13 +0000
Message-ID: <71291.c544434949@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-544434949
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: I updated the nixos test to use `pebble` instead of `boulder`. This greatly simplifies the test setup.

The test fails to verify the `ACME` challenge though:

```
webserver# [   57.835630] simp_le[958]: 2019-10-21 09:18:24,315:DEBUG:acme.client:1074: Ignoring wrong Content-Type ('application/json; charset=utf-8') for JSON decodable response
webserver# [   57.837970] simp_le[958]: 2019-10-21 09:18:24,315:DEBUG:acme.client:1170: Storing nonce: _FOm_wjBIrYH5Ksz_Hh_NA
webserver# [   57.840068] simp_le[958]: 2019-10-21 09:18:24,315:ERROR:simp_le:1396: CA marked some of the authorizations as invalid, which likely means it could not access http://example.com/.well-known/acme-challenge/X. Did you set correct path in -d example.com:path or --default_root? Are all your domains accessible from the internet? Please check your domains' DNS entries, your host's network/firewall setup and your webserver config. If a domain's DNS entry has both A and AAAA fields set up, some CAs such as Let's Encrypt will perform the challenge validation over IPv6. If your DNS provider does not answer correctly to CAA records request, Let's Encrypt won't issue a certificate for your domain (see https://letsencrypt.org/docs/caa/). Failing authorizations: https://acme-v02.api.letsencrypt.org/authZ/opP7vohupK_49LzEKh62LXnMGTcd-meB-WkMTG7g7FA
webserver# [   57.849415] simp_le[958]: 2019-10-21 09:18:24,315:DEBUG:simp_le:1098: Removing validation file at /var/lib/acme/acme-challenge/.well-known/acme-challenge/JrPTTeuRm-JZnHXl4mlFw_zDjFtc6FHQljSxVLJvHAc
webserver# [   57.852355] simp_le[958]: Traceback (most recent call last):
webserver# [   57.853799] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1370, in finalize_order
webserver# [   57.856380] simp_le[958]:     finalized_order = client.poll_and_finalize(order)
webserver# [   57.864375] simp_le[958]:   File "/nix/store/dprgpwvqjrgmmzkj9z0zslajqm646qs3-python3.7-acme-0.39.0/lib/python3.7/site-packages/acme/client.py", line 712, in poll_and_finalize
webserver# [   57.867797] simp_le[958]:     orderr = self.poll_authorizations(orderr, deadline)
webserver# [   57.870065] simp_le[958]:   File "/nix/store/dprgpwvqjrgmmzkj9z0zslajqm646qs3-python3.7-acme-0.39.0/lib/python3.7/site-packages/acme/client.py", line 736, in poll_authorizations
webserver# [   57.875439] simp_le[958]:     raise errors.ValidationError(failed)
webserver# [   57.877772] simp_le[958]: acme.errors.ValidationError
webserver# [   57.880609] simp_le[958]: During handling of the above exception, another exception occurred:
webserver# [   57.883472] simp_le[958]: Traceback (most recent call last):
webserver# [   57.885852] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1443, in persist_new_data
webserver# [   57.888833] simp_le[958]:     order = finalize_order(client, order)
webserver# [   57.890910] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1397, in finalize_order
webserver# [   57.893932] simp_le[958]:     raise Error('Challenge validation has failed, see error log.')
webserver# [   57.896218] simp_le[958]: simp_le.Error: Challenge validation has failed, see error log.
webserver# [   57.898495] simp_le[958]: During handling of the above exception, another exception occurred:
webserver# [   57.900684] simp_le[958]: Traceback (most recent call last):
webserver# [   57.910045] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1565, in main
webserver# [   57.913206] simp_le[958]:     return main_with_exceptions(cli_args)
webserver# [   57.915430] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1549, in main_with_exceptions
webserver# [   57.918763] simp_le[958]:     persist_new_data(args, existing_data)
webserver# [   57.925412] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1464, in persist_new_data
webserver# [   57.934429] simp_le[958]:     chain=None,
webserver# [   57.942299] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 1128, in persist_data
webserver# [   57.955529] simp_le[958]:     plugin.save(new_data)
webserver# [   57.956973] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 648, in savethe following new units were started:
webserver# [   57.965594] simp_le[958]:     pems = [self.dump_cert(data.cert)]
webserver# [   57.967550] simp_le[958]:   File "/nix/store/na49jaw0ym7mr9cvfg1wya0izav0dxn7-simp_le-client-0.16.0/lib/python3.7/site-packages/simp_le.py", line 468, in dump_certacme-b.example.com.service, acme-b.example.com.timer, acme-finished-b.example.com.target
webserver# warning: the following units failed: acme-a.example.com.service
```

I won't have any spare time to dedicate to this for the next couple of days, feel free to push on this PR if needed.
