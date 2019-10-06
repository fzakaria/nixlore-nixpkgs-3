From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: better integration with systemd
Date: Sun, 06 Oct 2019 13:05:53 +0000
Message-ID: <53033.c538745388@nixpkgs.nixlore.dev>
In-Reply-To: <53033@nixpkgs.nixlore.dev>
References: <53033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53033#issuecomment-538745388
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following example creates a vswitch named `vswitch` with one internal (= system) interface named `test`, with vlan 100 encapsulation (like SVI 100 in a switch, with eth0 configured as trunk).

The `test` interface can then be used as a regular interface in the system (works with `systemd` configuration mode, since scripted has problems on its own).

```nix
networking.vswitches = {
  vswitch = {
    interfaces = [
      {
        name="eth0";
      }
      {
        name="test";
        vlan=100;
        type="internal";
      }
    ];
  };
};
```

I this something that could help you ?
