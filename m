From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add derivation for the virtualbox oracle extension pack
Date: Mon, 20 Aug 2018 04:23:20 +0000
Message-ID: <44896.c414193646@nixpkgs.nixlore.dev>
In-Reply-To: <44896@nixpkgs.nixlore.dev>
References: <44896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44896#issuecomment-414193646
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Thanks for bringing this up.

I didn't realize that adding a test with the extension pack would effectively add it to cache.nixos.org.

Do you know of any way to keep the test (since it is generally useful), but make sure the extension pack is not cached on cache.nixos.org?  Is there maybe some way to set the test as "do not run on cache.nixos.org"?

It looks like there are other tests in nixos/tests that use code with a similar warning in the license.

Specifically, the elk.nix code:

https://github.com/NixOS/nixpkgs/blob/7e0d2e901c5a8ac152b9752f558f9233e69b14b4/nixos/tests/elk.nix#L1-L7

https://github.com/NixOS/nixpkgs/blob/7e0d2e901c5a8ac152b9752f558f9233e69b14b4/nixos/tests/elk.nix#L103-L113

If you specify `enableUnfree`, then ElasticSearch with the following license is used:

https://github.com/elastic/elasticsearch/blob/master/licenses/ELASTIC-LICENSE.txt

However, it looks like `enableUnfree` defaults to `false`, so I'm betting that these aren't cached on cache.nixos.org.

Maybe the virtualbox tests should be changed to work like this as well?

(Also, this is only tangentially related, but I couldn't find an explanation of what the `--store` flag does in the `nix path-info` command.  It doesn't appear to be explained in the output of `nix --help` or `nix path-info --help`.  Is there an explanation of what it is doing somewhere?)
