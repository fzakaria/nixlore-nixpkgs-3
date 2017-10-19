From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 19 Oct 2017 11:58:13 +0000
Message-ID: <30289.c337885583@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-337885583
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I am just spamming what I am doing right now)



OK, here is what I get in my journal:

```
Oct 19 07:43:23 nixus dockerd[4474]: time="2017-10-19T07:43:23.429265895-04:00" level=info msg="IPv6 enabled; Adding default IPv6 external servers: [nameserver 2001:4860:4860::8888 nameserver 2001:4860:4860::8844]"
Oct 19 07:43:23 nixus dockerd[4474]: time="2017-10-19T07:43:23.449767410-04:00" level=error msg="fatal task error" error="starting container failed: subnet sandbox join failed for \"10.255.0.0/16\": error creating vxlan interface: operation not supported" module="node/agent/taskmanager" node.id=5v06hk9wid3uqbrgbu4g3kuh1 service.id=c9hqt12xcigcewuhcrvsjdqhc task.id=wdonqng0atweuptgubxey9nv1
```

My containers never come further than "Created"

```
λ docker ps -a
CONTAINER ID        IMAGE                        COMMAND                  CREATED              STATUS              PORTS               NAMES
e69aed35700b        rabbitmq:3.6.12-management   "docker-entrypoint..."   3 seconds ago        Created                                 rabbit.1.k8i6ax2e9n73ll5l188vnh6wn
b55b460a9224        rabbitmq:3.6.12-management   "docker-entrypoint..."   24 seconds ago       Created                                 rabbit.1.wdonqng0atweuptgubxey9nv1
4437845b15e6        rabbitmq:3.6.12-management   "docker-entrypoint..."   About a minute ago   Created                                 rabbit.1.v226cvupvra2k7gicea9lcuk6
bf045c8cac83        rabbitmq:3.6.12-management   "docker-entrypoint..."   About a minute ago   Created                                 rabbit.1.wr3m29940gf1hcr5meeeo0586
ed321c4daf85        rabbitmq:3.6.12-management   "docker-entrypoint..."   About a minute ago   Created                                 rabbit.1.r06y4z1irooxkf9eas7mmzhpb
```

Turns out I need the `vxlan` kernel module as per docker/machine#2753 (which is included by default but I have dynamic module loading disabled)
