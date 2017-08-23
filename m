From: "GlennS" <GlennS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python linode-api: 4.1.1b2 -> 4.1.2b0
Date: Wed, 23 Aug 2017 14:06:01 +0000
Message-ID: <28505.c324343538@nixpkgs.nixlore.dev>
In-Reply-To: <28505@nixpkgs.nixlore.dev>
References: <28505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28505#issuecomment-324343538
X-GitHub-Login: GlennS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For testing I have done:

nix-build -A python2Packages.linode-api on Linux
nix-build -A python3Packages.linode-api on Linux
nix-build -A python2Packages.linode-api on NixOS
nix-build -A python3Packages.linode-api on NixOS

Then, on Linux:

`NIX_PATH="~/nixpkgs" nix-shell -p python2.Packages.linode-api`

`python2`
```
import linode
personal_api_key="<my_key_here>"

client = linode.LinodeClient(personal_api_key)
region = client.get_regions()[4]
dist = [dist for dist in client.linode.get_distributions(linode.Distribution.vendor == "Debian") if dist.id == "linode/debian8"][0]
plan = [plan for plan in client.linode.get_types() if plan.id == "g5-nanode-1"][0]
service = linode.Service(client, plan.id)
instance, something = client.linode.create_instance(service, region, dist, label = "hello", group = "test")

instance.delete()
```
I also repeated this with python3Packages.linode-api and python3.

I haven't used build-use-sandbox, and would appreciate some help in understanding a good way to set that up (assuming it would be useful for this?).

I haven't made any automated tests, and am not sure whether or not it's a good idea given that they would always fail unless hand-edited to include an API key.
