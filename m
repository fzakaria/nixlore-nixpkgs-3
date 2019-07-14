From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: nginx configuration test fails during nixos-rebuild switch when you have an existing virtualhost and add a new one
Date: Sun, 14 Jul 2019 21:45:38 +0000
Message-ID: <60180.c511237886@nixpkgs.nixlore.dev>
In-Reply-To: <60180@nixpkgs.nixlore.dev>
References: <60180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60180#issuecomment-511237886
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also happened to me just now on 1 of 3 nixops machines running 19.03:

```
machine2.................................> activation finished successfully
machine3.................................> activation finished successfully
machine1.................................> warning: the following units failed: acme-deadpager.com.service
machine1.................................> 
machine1.................................> ● acme-deadpager.com.service - Renew ACME Certificate for deadpager.com
machine1.................................>    Loaded: loaded (/nix/store/krldvvxfh4r659h7a48s699197mz2jiv-unit-acme-deadpager.com.service/acme-deadpager.com.service; enabled; vendor preset: enabled)
machine1.................................>    Active: failed (Result: exit-code) since Sun 2019-07-14 21:43:17 UTC; 30ms ago
machine1.................................>   Process: 5829 ExecStopPost=/nix/store/bs7aydb9ynh1zrcg1va4gkfqr6lj67yf-unit-script-acme-deadpager.com-post-stop (code=exited, status=0/SUCCESS)
machine1.................................>   Process: 5737 ExecStart=/nix/store/l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start (code=exited, status=2)
machine1.................................>   Process: 5729 ExecStartPre=/nix/store/4cj9ifn95j8c014rdh7q4gcwziv4yy7k-unit-script-acme-deadpager.com-pre-start (code=exited, status=0/SUCCESS)
machine1.................................>  Main PID: 5737 (code=exited, status=2)
machine1.................................> 
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]:   File "/nix/store/lgsqhw0cyfw6zy0bs38q7rpx30j9kqv8-simp_le-client-0.9.0/lib/python3.7/site-packages/simp_le.py", line 563, in save
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]:     pems = [self.dump_cert(data.cert)]
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]:   File "/nix/store/lgsqhw0cyfw6zy0bs38q7rpx30j9kqv8-simp_le-client-0.9.0/lib/python3.7/site-packages/simp_le.py", line 449, in dump_cert
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]:     return OpenSSL.crypto.dump_certificate(self.typ, data.wrapped).strip()
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]: AttributeError: 'NoneType' object has no attribute 'wrapped'
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]: Unhandled error has happened, traceback is above
machine1.................................> Jul 14 21:43:17 machine1 l95avd3g50xbgbbhck6vblavy0g2yxkc-unit-script-acme-deadpager.com-start[5737]: Debugging tips: -v improves output verbosity. Help is available under --help.
machine1.................................> Jul 14 21:43:17 machine1 systemd[1]: acme-deadpager.com.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
machine1.................................> Jul 14 21:43:17 machine1 systemd[1]: acme-deadpager.com.service: Failed with result 'exit-code'.
machine1.................................> Jul 14 21:43:17 machine1 systemd[1]: Failed to start Renew ACME Certificate for deadpager.com.
```
