From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simp_le is broken on nixos-unstable-small
Date: Sun, 25 Mar 2018 23:05:30 +0000
Message-ID: <37689.c376011269@nixpkgs.nixlore.dev>
In-Reply-To: <37689@nixpkgs.nixlore.dev>
References: <37689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37689#issuecomment-376011269
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: There is a VM test for [`acme`](https://github.com/NixOS/nixpkgs/blob/a0c525bd0a93fba70471392b8651882b52197788/nixos/tests/acme.nix) which you can use to test this. The error described here was already caught with that test, but it still seems that it's not yet entirely fixed:

```
webserver# [   16.370413] acme-example.com-start[781]: 2018-03-25 20:07:33,461:DEBUG:simp_le:1546: ('-v', '-d', 'example.com', '--default_root', '/var/lib/acme/acme-challenge', '--valid_min', '2592000', '-f', 'fullchain.pem', '-f', 'full.pem', '-f', 'key.pem', '-f', 'account_key.json') parsed as Namespace(account_key_public_exponent=65537, account_key_size=4096, cert_key_size=4096, default_root='/var/lib/acme/acme-challenge', email=None, help=False, integration_test=False, ioplugins=['fullchain.pem', 'full.pem', 'key.pem', 'account_key.json'], reuse_key=False, revoke=False, server='https://acme-v01.api.letsencrypt.org/directory', test=False, user_agent='simp_le/0.8.0', valid_min=2592000, verbose=True, version=False, vhosts=[Vhost(name='example.com', root=None)])
webserver# [   16.385653] acme-example.com-start[781]: 2018-03-25 20:07:33,470:DEBUG:simp_le:336: Loading fullchain.pem
webserver# [   16.387494] acme-example.com-start[781]: Not enough PEM encoded messages were found in fullchain.pem; at least 2 were expected, found 1.
webserver# [   16.390363] acme-example.com-start[781]: Debugging tips: -v improves output verbosity. Help is available under --help.
```
