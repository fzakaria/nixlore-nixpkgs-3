From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Thu, 18 Jul 2024 20:17:15 +0000
Message-ID: <68349.c2237487228@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-2237487228
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden Thanks so much for the great feature.

Sorry, but how to set a nested value like the log max-size please?
```
root@sidendemosen:/home/das# cat /etc/docker/daemon.json 
{
	"userland-proxy": false,
	"iptables": true,
	"ip6tables": false,
	"experimental": false,
	"metrics-addr": "0.0.0.0:9323",
	"log-driver": "json-file",
        "log-opts": {
                "max-size": "10m",                <----- ?
                "max-file": "10"
        }
}
```
