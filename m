From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support network-namespace based wireguard vpn setup [feature request]
Date: Mon, 31 Dec 2018 15:55:35 +0000
Message-ID: <52411.c450661394@nixpkgs.nixlore.dev>
In-Reply-To: <52411@nixpkgs.nixlore.dev>
References: <52411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52411#issuecomment-450661394
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to configure the netns after it got exposed to `ip netns` but `JoinsNamespaceOf` and `PrivateNetwork` still require the use of `ip netns exec` to actually use it (or maybe the way I'm setting it up is wrong)

`ls -la /sys/class/net`
```
fg12-unit-script-netns-test-start[30310]: drwxr-xr-x  2 root root 0 Dec 31 10:51 .
fg12-unit-script-netns-test-start[30310]: drwxr-xr-x 55 root root 0 Dec 31 10:51 ..
fg12-unit-script-netns-test-start[30310]: lrwxrwxrwx  1 root root 0 Dec 31 10:51 docker.
fg12-unit-script-netns-test-start[30310]: lrwxrwxrwx  1 root root 0 Dec 31 10:51 lo
fg12-unit-script-netns-test-start[30310]: lrwxrwxrwx  1 root root 0 Dec 31 10:51 wlp...
```

`ip netns exec physical ls -la /sys/class/net`
```
fg12-unit-script-netns-test-start[30310]: drwxr-xr-x  2 root root 0 Dec 31 10:51 .
fg12-unit-script-netns-test-start[30310]: drwxr-xr-x 55 root root 0 Dec 31 10:51 ..
fg12-unit-script-netns-test-start[30310]: lrwxrwxrwx  1 root root 0 Dec 31 10:51 lo
```

My configuration is
```nix
systemd.services = {
    "netns-${NETNS}" = {
      # Automatically create namespace
      # after = [ "run-netns.mount" ];
      # wants = [ "run-netns.mount" ];
      # wantedBy = [ "network.target" ];

      description = "Wireguard network namespace `${NETNS}`";
      documentation = [ "https://github.com/systemd/systemd/issues/2741#issuecomment-433979748" ];
      path = with pkgs; [ iproute utillinux ];
      serviceConfig = {
        Type = "oneshot";
        PrivateNetwork = true;
        RemainAfterExit = true;
      };

      postStop = ''
        ip netns del ${NETNS}
      '';

      script = ''
        ip netns add ${NETNS}
        umount /run/netns/${NETNS}
        mount --bind /proc/self/ns/net /run/netns/${NETNS}
      '';
    };

    netns-test = {
      # after = [ "netns-${NETNS}" ];
      # bindsTo = [ "netns-${NETNS}" ];
      # requires = [ "netns-${NETNS}" ];

      path = with pkgs; [ iproute ];
      unitConfig.JoinsNamespaceOf = "netns-${NETNS}.service";
      serviceConfig = {
        PrivateNetwork = true;
      };
      script = ''
        _NETNS=$(ip netns identify)

        ip netns list
        echo "CURRENT NETNS"
        echo "netns ''${_NETNS}"
        ip netns identify
        ls -la /sys/class/net
        ip netns exec ${NETNS} ls -la /sys/class/net
        echo "END"
      '';
    };
};
```

while executing
```sh
systemctl start netns-physical
systemctl start netns-test
systemctl status netns-test
```
