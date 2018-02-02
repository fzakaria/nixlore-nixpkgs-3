From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Fri, 02 Feb 2018 09:24:38 +0000
Message-ID: <17106.c362532226@nixpkgs.nixlore.dev>
In-Reply-To: <17106@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#issuecomment-362532226
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested it with:

```nix
{
  services.openafsServer = {
    enable = true;
    cellServDB = [{
      ip = "127.0.0.1"; dnsname = "localhost";
    }];
    cellName = "localhost";
  };
  services.kerberos_server.enable = true;
}
```

However I need still need a keytab:
```console
$ sudo systemctl status openafs-server.service
● openafs-server.service - OpenAFS server
   Loaded: loaded (/nix/store/ghlkq2hnkv8pcyxiam9sjl7mb9jclllx-unit-openafs-server.service/openafs-server.service; enabled; vendor preset: enabled)
   Active: inactive (dead)
Condition: start condition failed at Fri 2018-02-02 09:17:45 GMT; 4min 39s ago
           └─ ConditionPathExists=/etc/openafs/server/rxkad.keytab was not met
```

How can I get a keytab for my local kerberos service?
Ideally the `enable` option should also mention that. 
At the moment the user is left in the dark.
