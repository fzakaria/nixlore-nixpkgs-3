From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Sat, 05 Aug 2017 19:51:11 +0000
Message-ID: <27967.c320466685@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320466685
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am stuck on networking setup.  Adding following to `configuration.nix` sets up the `lxdbr0`:

```nix
{
  networking.bridges.lxdbr0 = {
      interfaces = [ ];
    };
}
```
 and I can start containers, but they have no addresses assigned:

```
$ lxc list
+------+---------+------+------+------------+-----------+
| NAME |  STATE  | IPV4 | IPV6 |    TYPE    | SNAPSHOTS |
+------+---------+------+------+------------+-----------+
| c0   | RUNNING |      |      | PERSISTENT | 0         |
+------+---------+------+------+------------+-----------+
```

The network seems to be used though:

```
$ lxc network list
+--------+----------+---------+-------------+---------+
|  NAME  |   TYPE   | MANAGED | DESCRIPTION | USED BY |
+--------+----------+---------+-------------+---------+
| lxdbr0 | bridge   | NO      |             | 1       |
+--------+----------+---------+-------------+---------+
| wlp3s0 | physical | NO      |             | 0       |
+--------+----------+---------+-------------+---------+
```

I've also tried adding this to the configuration:

```nix
{
  virtualisation.lxc.defaultConfig = ''
    lxc.net.0.type = veth
    lxc.net.0.flags = up
    lxc.net.0.link = lxdbr0
    lxc.net.0.ipv4 = auto
    lxc.net.0.ipv4.geteway = auto

  '';
}
```

but it seems to have no effect.

Alternatively I've also tried to create a network using LXD, but that failed:

```
$ lxc network create lxdbr1 type=bridge
error: not implemented
```

Same with using  LXD to set options of the network created by NixOS:

```
$ lxc network set lxdbr0 ipv4.address=auto
error: Only managed networks can be modified.
```

Perhaps @stgraber could help here, please :-)
