From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME stopped working in 16.09
Date: Thu, 15 Dec 2016 11:46:34 +0000
Message-ID: <21144.c267308906@nixpkgs.nixlore.dev>
In-Reply-To: <21144@nixpkgs.nixlore.dev>
References: <21144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21144#issuecomment-267308906
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error:
```
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: 2016-12-15 11:44:52,067:DEBUG:root:611: Received <Response [200]>. Headers: {'Content-Length': '352', 'Expires': 'Thu, 15 Dec 2016 11:44:52 GMT', 'Boulder-Request-Id': 'CENSORED', 'Strict-Transport-Security': 'max-age=604800', 'Server': 'nginx', 'Connection': 'keep-alive', 'Pragma': 'no-cache', 'Cache-Control': 'max-age=0, no-cache, no-store', 'Date': 'Thu, 15 Dec 2016 11:44:52 GMT', 'X-Frame-Options': 'DENY', 'Content-Type': 'application/json', 'Replay-Nonce': 'SENSORED'}. Content: '{\n  "key-change": "https://acme-v01.api.letsencrypt.org/acme/key-change",\n  "new-authz": "https://acme-v01.api.letsencrypt.org/acme/new-authz",\n  "new-cert": "https://acme-v01.api.letsencrypt.org/acme/new-cert",\n  "new-reg": "https://acme-v01.api.letsencrypt.org/acme/new-reg",\n  "revoke-cert": "https://acme-v01.api.letsencrypt.org/acme/revoke-cert"\n}'
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: 2016-12-15 11:44:52,069:DEBUG:acme.client:551: Received response <Response [200]> (headers: {'Content-Length': '352', 'Expires': 'Thu, 15 Dec 2016 11:44:52 GMT', 'Boulder-Request-Id': 'CENSORED-', 'Strict-Transport-Security': 'max-age=604800', 'Server': 'nginx', 'Connection': 'keep-alive', 'Pragma': 'no-cache', 'Cache-Control': 'max-age=0, no-cache, no-store', 'Date': 'Thu, 15 Dec 2016 11:44:52 GMT', 'X-Frame-Options': 'DENY', 'Content-Type': 'application/json', 'Replay-Nonce': 'CENCORED'}): '{\n  "key-change": "https://acme-v01.api.letsencrypt.org/acme/key-change",\n  "new-authz": "https://acme-v01.api.letsencrypt.org/acme/new-authz",\n  "new-cert": "https://acme-v01.api.letsencrypt.org/acme/new-cert",\n  "new-reg": "https://acme-v01.api.letsencrypt.org/acme/new-reg",\n  "revoke-cert": "https://acme-v01.api.letsencrypt.org/acme/revoke-cert"\n}'
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: Traceback (most recent call last):
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/87sfbwxk40p17qyh81h88ym56a3iakyy-simp_le-2016-04-17/lib/python2.7/site-packages/simp_le.py", line 1401, in main
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     return main_with_exceptions(cli_args)
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/87sfbwxk40p17qyh81h88ym56a3iakyy-simp_le-2016-04-17/lib/python2.7/site-packages/simp_le.py", line 1386, in main_with_exceptions
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     persist_new_data(args, existing_data)
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/87sfbwxk40p17qyh81h88ym56a3iakyy-simp_le-2016-04-17/lib/python2.7/site-packages/simp_le.py", line 1282, in persist_new_data
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     client = registered_client(args, existing_data.account_key)
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/87sfbwxk40p17qyh81h88ym56a3iakyy-simp_le-2016-04-17/lib/python2.7/site-packages/simp_le.py", line 1224, in registered_client
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     client = acme_client.Client(directory=args.server, key=key, net=net)
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/fwr3rv5z3s5x6pgwrcna7jf6cpc8pd82-python2.7-acme-0.5.0/lib/python2.7/site-packages/acme/client.py", line 63, in __init__
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     self.net.get(directory).json())
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:   File "/nix/store/fwr3rv5z3s5x6pgwrcna7jf6cpc8pd82-python2.7-acme-0.5.0/lib/python2.7/site-packages/acme/messages.py", line 169, in from_json
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]:     raise jose.DeserializationError(str(error))
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: DeserializationError: Deserialization error: Wrong directory fields
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: Unhandled error has happened, traceback is above
Dec 15 11:44:52 arianvp.me acme-arianvp.me-start[4919]: Debugging tips: -v improves output verbosity. Help is available under --help.
Dec 15 11:44:52 arianvp.me systemd[1]: acme-arianvp.me.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Dec 15 11:44:52 arianvp.me systemd[1]: Failed to start Renew ACME Certificate for arianvp.me.
Dec 15 11:44:52 arianvp.me systemd[1]: acme-arianvp.me.service: Unit entered failed state.
Dec 15 11:44:52 arianvp.me systemd[1]: acme-arianvp.me.service: Failed with result 'exit-code'.

```
