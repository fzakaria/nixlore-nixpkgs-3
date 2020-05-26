From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable IPv6 for docker by configuration
Date: Tue, 26 May 2020 11:43:22 +0000
Message-ID: <68349.c633973565@nixpkgs.nixlore.dev>
In-Reply-To: <68349@nixpkgs.nixlore.dev>
References: <68349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68349#issuecomment-633973565
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of Docker 19.03, the content of `/etc/docker/daemon.json` needs to be something like this
```json
{
  "ipv6": true,
  "fixed-cidr-v6": "fd00::/80"
}
```
(ref: https://medium.com/@skleeschulte/how-to-enable-ipv6-for-docker-containers-on-ubuntu-18-04-c68394a219a2)

The documentation https://docs.docker.com/config/daemon/ipv6/ has 12 upvotes, 241 downvotes, indicating it is not telling the whole truth.

I tried @alanpearce 's method, but observed that /etc/systemd/system/docker.service content to be unchanged, that is, no `--config-file` flag.
