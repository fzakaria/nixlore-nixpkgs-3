From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-bitcoinlib: init at 0.9.0
Date: Fri, 22 Dec 2017 08:34:56 +0000
Message-ID: <32948.r85261685@nixpkgs.nixlore.dev>
In-Reply-To: <32948@nixpkgs.nixlore.dev>
References: <32948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32948#pullrequestreview-85261685
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Better use the following to test
```
nix-shell -p  'python3.withPackages(ps: with ps; [ bitcoinlib ])' -I nixpkgs=. --run 'python3 -c "import bitcoin.rpc"'
```
Or even better:
```
$(nix-build -E 'with import ./. {}; python3.withPackages(ps: with ps; [ bitcoinlib ])')/bin/python3 -c "import bitcoin.rpc"
```
The issue with testing with `nix-shell` is that it adds build-time dependencies. That's why it could find `openssl`. 

You will need to patch the following line to hardcode a path to that library.
https://github.com/petertodd/python-bitcoinlib/blob/5e150ac4a50791e6293752ceef8647b9bb3273c0/bitcoin/core/key.py#L33
