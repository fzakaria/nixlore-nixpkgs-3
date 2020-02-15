From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tomcat manager webapp
Date: Sat, 15 Feb 2020 01:00:19 +0000
Message-ID: <79963.c586535661@nixpkgs.nixlore.dev>
In-Reply-To: <79963@nixpkgs.nixlore.dev>
References: <79963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79963#issuecomment-586535661
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it may be a problem of documentation, but default list of webapps contains manager webapp: https://nixos.org/nixos/options.html#services.tomcat.webapps
```
$ cat example.nix 
{
  documentation.nixos.enable = false;

  containers.test3.config = {config, ...}: 
        {
          services.tomcat.enable = true;
        };
}

[root@test3:~]# ls /var/tomcat/webapps/
docs  examples  host-manager  manager  ROOT
```
