From: "regellosigkeitsaxiom" <regellosigkeitsaxiom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Tue, 11 Jul 2017 07:46:34 +0000
Message-ID: <27105.c314362761@nixpkgs.nixlore.dev>
In-Reply-To: <27105@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#issuecomment-314362761
X-GitHub-Login: regellosigkeitsaxiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat will this configuration work for your purpose?

```Nix
{
  networking.hostname="foobar";
  networking.fqdn = cfg.networking.hostname + ".example.com.";
  networking.hosts = {
    "93.184.216.34" = [ cfg.networking.fqdn ];
  };
}
```

While it might be nice to have options like `networking.domain` and `networking.publicIP`, I have no idea what places beside /etc/hosts they should affect (and if nowadays they make any sense at all), so I myself would rather refrain from adding them until I gain this knowledge.
