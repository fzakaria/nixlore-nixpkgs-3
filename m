From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.containers*: port rest to python
Date: Sun, 01 Dec 2019 15:50:53 +0000
Message-ID: <74761.c560123656@nixpkgs.nixlore.dev>
In-Reply-To: <74761@nixpkgs.nixlore.dev>
References: <74761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74761#issuecomment-560123656
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc not sure I follow. Like changing this
```
          machine.succeed("ping -n -c 1 192.168.0.100")
          machine.succeed("ping -n -c 1 fc00::2")
```
into
```
          machine.succeed("ping -n -c 1 192.168.0.100 && ping -n -c 1 fc00::2")
```
?
