From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Grafana configuration
Date: Sun, 03 Nov 2019 17:51:40 +0000
Message-ID: <53874.c549161719@nixpkgs.nixlore.dev>
In-Reply-To: <53874@nixpkgs.nixlore.dev>
References: <53874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53874#issuecomment-549161719
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found some bugs with this.  For some reason, non of the introduced options here actually get typechecked by the nixos module system.

E.g. you can omit any of the fields and it will just compile. Also if you mistype any of the fields it works, and it also works when you use the wrong type anywhere.

I have a feeling the typechekcing is somehow disabled due to the custom `apply` function used; but not sure.

e.g. the following config just works, whilst it's clearly wrong:

```
      grafana.provision.datasources = [
        {
          # name = "hello"; # name is mandatory but I can leave it out
          editable = "hello i should be a boolean but i made it a string";
          type = "prometheus";
          url = "http://127.0.0.1:9090"; # TODO make configurable
        }
      ];

```
