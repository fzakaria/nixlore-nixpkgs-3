From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 11:39:10 +0000
Message-ID: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was upgrading from nixos-17.03 prerelase (commit `c64c26af`) to the newly released nixos-17.03 stable (commit `0c041520`). Deploying with nixops, it got stuck when activating the systemd service for ACME.

## Technical details

In `journalctl`, first:
```
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: 2017-04-01 11:11:54,529:DEBUG:requests.packages.urllib3.connectionpool:395: https://acme-v01.api.letsencrypt.or
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: 2017-04-01 11:11:54,530:DEBUG:acme.client:641: Received response:
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: HTTP 409
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Server: nginx
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Content-Type: application/problem+json
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Content-Length: 107
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Boulder-Request-Id: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Boulder-Requester: 1234567
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Location: https://acme-v01.api.letsencrypt.org/acme/reg/1234567
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Replay-Nonce: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA-Ww
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Expires: Sat, 01 Apr 2017 11:11:54 GMT
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Cache-Control: max-age=0, no-cache, no-store
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Pragma: no-cache
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Date: Sat, 01 Apr 2017 11:11:54 GMT
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: Connection: close
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: {
Apr 01 11:11:54 machine1 acme-example.com-start[11283]:   "type": "urn:acme:error:malformed",
Apr 01 11:11:54 machine1 acme-example.com-start[11283]:   "detail": "Registration key is already in use",
Apr 01 11:11:54 machine1 acme-example.com-start[11283]:   "status": 409
Apr 01 11:11:54 machine1 acme-example.com-start[11283]: }
```
then 5 minutes later the failure:
```
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: 2017-04-01 11:16:09,350:DEBUG:requests.packages.urllib3.connectionpool:395: https://acme-v01.api.letsencrypt.org:443 "POST /acme/new-authz HTTP/1.1" 201 1001
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: 2017-04-01 11:16:09,350:DEBUG:acme.client:641: Received response:
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: HTTP 201
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Server: nginx
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Content-Type: application/json
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Content-Length: 1001
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Boulder-Request-Id: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Boulder-Requester: 8807399
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Link: <https://acme-v01.api.letsencrypt.org/acme/new-cert>;rel="next"
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Location: https://acme-v01.api.letsencrypt.org/acme/authz/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Replay-Nonce: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: X-Frame-Options: DENY
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Strict-Transport-Security: max-age=604800
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Expires: Sat, 01 Apr 2017 11:16:09 GMT
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Cache-Control: max-age=0, no-cache, no-store
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Pragma: no-cache
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Date: Sat, 01 Apr 2017 11:16:09 GMT
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Connection: keep-alive
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: {
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   "identifier": {
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     "type": "dns",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     "value": "example.com"
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   },
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   "status": "pending",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   "expires": "2017-04-08T11:16:09.230426009Z",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   "challenges": [
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     {
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "type": "http-01",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "status": "pending",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "uri": "https://acme-v01.api.letsencrypt.org/acme/challenge/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA/123456789",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "token": "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     },
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     {
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "type": "tls-sni-01",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "status": "pending",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "uri": "https://acme-v01.api.letsencrypt.org/acme/challenge/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA/123456787",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "token": "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     },
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     {
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "type": "dns-01",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "status": "pending",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "uri": "https://acme-v01.api.letsencrypt.org/acme/challenge/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA/123456789",
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       "token": "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     }
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   ],
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   "combinations": [
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     [
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       2
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     ],
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     [
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       0
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     ],
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     [
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:       1
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     ]
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   ]
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: }
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: 2017-04-01 11:16:09,350:DEBUG:acme.client:666: Storing nonce: AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Traceback (most recent call last):
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   File "/nix/store/8s4lhfv87hq8w104jp2qgk9a7msvpz1a-simp_le-client-0.1.1/lib/python2.7/site-packages/simp_le.py", line 1401, in main
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     return main_with_exceptions(cli_args)
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   File "/nix/store/8s4lhfv87hq8w104jp2qgk9a7msvpz1a-simp_le-client-0.1.1/lib/python2.7/site-packages/simp_le.py", line 1386, in main_with_exceptions
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     persist_new_data(args, existing_data)
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   File "/nix/store/8s4lhfv87hq8w104jp2qgk9a7msvpz1a-simp_le-client-0.1.1/lib/python2.7/site-packages/simp_le.py", line 1297, in persist_new_data
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     save_validation(roots[name], challb, validation)
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:   File "/nix/store/8s4lhfv87hq8w104jp2qgk9a7msvpz1a-simp_le-client-0.1.1/lib/python2.7/site-packages/simp_le.py", line 982, in save_validation
Apr 01 11:16:09 machine1 acme-example.com-start[11283]:     with open(path, 'w') as validation_file:
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: IOError: [Errno 13] Permission denied: u'/var/lib/acme/acme-challenge/.well-known/acme-challenge/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Unhandled error has happened, traceback is above
Apr 01 11:16:09 machine1 acme-example.com-start[11283]: Debugging tips: -v improves output verbosity. Help is available under --help.
Apr 01 11:16:09 machine1 systemd[1]: acme-example.com.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Apr 01 11:16:09 machine1 systemd[1]: Failed to start Renew ACME Certificate for example.com.
Apr 01 11:16:09 machine1 systemd[1]: acme-example.com.timer: Adding 10min 21.272622s random time.
Apr 01 11:16:09 machine1 systemd[1]: acme-example.com.service: Unit entered failed state.
Apr 01 11:16:09 machine1 systemd[1]: acme-example.com.timer: Adding 40min 11.287818s random time.
Apr 01 11:16:09 machine1 systemd[1]: acme-example.com.service: Failed with result 'exit-code'.
Apr 01 11:16:10 machine1 nixos[10872]: switching to system configuration /nix/store/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-nixos-system-machine1-17.03pre-git failed (status 4)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24529
