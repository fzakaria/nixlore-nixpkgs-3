From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roaming laptop: network proxy configuration
Date: Thu, 09 Aug 2018 05:34:18 +0000
Message-ID: <27535.c411641981@nixpkgs.nixlore.dev>
In-Reply-To: <27535@nixpkgs.nixlore.dev>
References: <27535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27535#issuecomment-411641981
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have worked around this using the `nesting.clone` option.

~~~
nesting.clone = [
        {
                boot.loader.grub.configurationName = "Work";
                networking.proxy.default = "http://proxy.work.com:80";
                networking.proxy.noProxy = "127.0.0.1,localhost,work.com";
                nix.binaryCaches = [
                        "http://nixcache.work.com"
                        "https://cache.nixos.org"
                ];
        }
];
~~~

When I need to switch network configuration, I use

~~~
$ sudo /run/current-system/fine-tune/child-1/bin/switch-to-configuration test
~~~

to switch to the configuration with proxy enabled. The only problem I have now is having this cloned configuration show up in the grub menu. I have filed PR #44495 to track this.
