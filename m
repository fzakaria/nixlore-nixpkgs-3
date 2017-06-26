From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override Wireguard unit?
Date: Mon, 26 Jun 2017 01:16:05 +0000
Message-ID: <26801.c310941909@nixpkgs.nixlore.dev>
In-Reply-To: <26801@nixpkgs.nixlore.dev>
References: <26801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26801#issuecomment-310941909
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. Sorry.
I have configured interface, like this:
```
  networking.wireguard.interfaces.wg0.privateKey = "BBB...";
  networking.wireguard.interfaces.wg0.listenPort = 50505;
  networking.wireguard.interfaces.wg0.peers = [
    {
      publicKey = "AAA...";
      endpoint = "[2a01:***:***::5]:60606;
      allowedIPs = [ "::/0" "0.0.0.0/0" ];
    }
  ];
```
But i don't want to use generated config from `generateUnit`, because i have my own unit with network namespace. They are differents (units)...
And it's not possible, because i have configured interface in `networking.wireguard.interfaces.wg0` that always return true in `mkIf`...
