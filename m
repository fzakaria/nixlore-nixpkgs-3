From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: make daemon.conf configurable
Date: Mon, 05 Dec 2016 10:07:04 +0000
Message-ID: <20888.r11301011@nixpkgs.nixlore.dev>
In-Reply-To: <20888@nixpkgs.nixlore.dev>
References: <20888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20888#pullrequestreview-11301011
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you have an example of a module implementing this?

A simple example would be
```nix
{ options.hardware.pulseaudio.daemon.config = mkOption {
    type = types.attrsOf types.unspecified;
    default = {};
    description = ''Config of the pulse daemon. See <literal>man pulse-daemon.conf</literal>.'';
  };

  config.environment.etc = [
    { target = "pulse/daemon.conf";
      text = lib.generators.toKeyValue {} config.hardware.pulseaudio.daemon.config; }
  ];
}
