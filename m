From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata service: fix permissions for apps.plugin
Date: Tue, 02 Jan 2018 16:53:59 +0000
Message-ID: <33331.rc159266580@nixpkgs.nixlore.dev>
In-Reply-To: <33331.patch.f3cba4f6bb61@nixpkgs.nixlore.dev>
References: <33331@nixpkgs.nixlore.dev> <33331.patch.f3cba4f6bb61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33331#discussion_r159266580
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/netdata.nix b/nixos/tests/netdata.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    startAll;
> +
> +    $netdata->waitForUnit("netdata.service");
> +    #check if netdata can read disk ops for root owned processes. if > 0, successful. verifies both netdata working and apps.plugin has elevated capabilities.
> +    $netdata->waitUntilSucceeds("curl -s http://localhost:19999/api/v1/data\?chart=users.pwrites | jq -e '[.data[range(10)][.labels | indices(\"root\")[0]]] | add | . > 0'") ;

Please split this string across multiple lines for readability:
```perl
my $cmd = <<'CMD';
curl -s http://localhost:19999/api/v1/data\?chart=users.pwrites | \
   jq -e '[.data[range(10)][.labels | indices("root")[0]]] | add | . > 0'
CMD
$netdata->waitUntilSucceeds($cmd); 
```
