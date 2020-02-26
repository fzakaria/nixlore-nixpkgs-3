From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nixos/acme: move the crt to fullchain.pem
Date: Wed, 26 Feb 2020 00:00:28 +0000
Message-ID: <80862.c591149901@nixpkgs.nixlore.dev>
In-Reply-To: <80862@nixpkgs.nixlore.dev>
References: <80862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80862#issuecomment-591149901
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ACME test seems to be a bit flakey:
```
client: must succeed: curl --cacert /tmp/ca.crt https://c.example.com/ | grep -qF 'hello world'
client #   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
client #                                  Dload  Upload   Total   Spent    Left  Speed
client #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100    12  100    12    0     0    571      0 --:--:-- --:--:-- --:--:--   571
(0.04 seconds)
(11.34 seconds)
(61.18 seconds)
3 out of 4 tests succeeded
The following tests have failed:
 - Test "Can request certificate for nginx service" failed with error: "command `curl --cacert /tmp/ca.crt https://a.example.com/ | grep -qF 'hello world'` failed (exit code 1)"
cleaning up
killing acmeStandalone (pid 62)
killing client (pid 9)
killing dnsserver (pid 21)
killing letsencrypt (pid 33)
killing webserver (pid 81)
(0.00 seconds)
builder for '/nix/store/slkvy1svhbq1raw4x1ix2wy3jwc87q26-vm-test-run-acme.drv' failed with exit code 1
error: build of '/nix/store/slkvy1svhbq1raw4x1ix2wy3jwc87q26-vm-test-run-acme.drv' failed
```

But it passed for me after a second run.
