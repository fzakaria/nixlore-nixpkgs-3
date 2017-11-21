From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft: manual configuration needed
Date: Tue, 21 Nov 2017 08:47:16 +0000
Message-ID: <30592.c345956559@nixpkgs.nixlore.dev>
In-Reply-To: <30592@nixpkgs.nixlore.dev>
References: <30592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30592#issuecomment-345956559
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into it on the weekend.

I'd just give an option to specify a config file and copy that over (probably similar to how files in `/etc` are handled):
```
services.minecraft-server = {
  enabled = true;
  configFile = "./MC.config";
};
```

In a second round id make the changes to alternatively be able to create the config on the fly:
```
services.minecraft-server = {
  enabled = true;
# configFile = "./MC.config";
  port = 1234;
  world = "myWorld";
  max-players = 50;
  ...
};
```
