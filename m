From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Wed, 13 Oct 2021 19:55:05 +0000
Message-ID: <68349.c942668827@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-942668827
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I worked on an `virtualisation.docker.daemonConfig` option. One that will be converted to JSON. It makes it easy to enable ipv6 for example using:

```
virtualisation.docker.daemonConfig.ipv6 = true;
virtualisation.docker.daemonConfig."fixed-cidr-v6" = "fd00::/80";
```

That said, it should already be possible to add ipv6 support using:

```
virtualisation.docker.extraOptions = "--ipv6 --fixed-cidr-v6 fd00::/80";
```
