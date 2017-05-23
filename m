From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Tue, 23 May 2017 15:12:20 +0000
Message-ID: <25857.c303430198@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-303430198
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also upgraded kibana to 5.4 using:

```nix
{
  kibana = super.kibana.overrideAttrs (_oldAttrs: {
    src = super.fetchurl {
      url = "https://artifacts.elastic.co/downloads/kibana/kibana-5.4.0-linux-x86_64.tar.gz";
      sha256 = "1g5i81wq77fk6pyaq3rpfqs2m23xsbz2cndh3rg4b59ibg5qv0sq";
    };
  });
}
```

The web interface appears in my browser:

![2017-05-23-171418_1202x702_scrot](https://cloud.githubusercontent.com/assets/576355/26361500/7893d5ba-3fdb-11e7-8b2c-3a266e881ec9.png)

but kibana is getting timeouts on elasticsearch:

![2017-05-23-171741_1202x468_scrot](https://cloud.githubusercontent.com/assets/576355/26361584/be55f006-3fdb-11e7-854e-1139b51a9929.png)
