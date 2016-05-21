From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Transmission: add support for ports < 1024 (needs systemd >= 229)
Date: Sat, 21 May 2016 19:29:29 +0000
Message-ID: <14227.c220796058@nixpkgs.nixlore.dev>
In-Reply-To: <14227@nixpkgs.nixlore.dev>
References: <14227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14227#issuecomment-220796058
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak: Like @joachifm says, giving transmission more privileges can be done locally, in configuration.nix:

```
systemd.services.transmission.serviceConfig.AmbientCapabilities = "cap_net_bind_service";
```

What do you think about that? Is it still something you think we should have in NixOS, or is it OK to keep it as a local configuration? (The more I think about it, the more I'm agreeing with @joachifm: NixOS services should run with as little permissions as possible.)
