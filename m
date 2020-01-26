From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SANE: BJNP discovery is blocked by default firewall rules
Date: Sun, 26 Jan 2020 22:41:12 +0000
Message-ID: <28406.c578550892@nixpkgs.nixlore.dev>
In-Reply-To: <28406@nixpkgs.nixlore.dev>
References: <28406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28406#issuecomment-578550892
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I've written, the workaround is to open UDP port 8612 explicitly. Something like:

```
networking.firewall = {
  allowedUDPPorts = [ 8612 ];
};
```
