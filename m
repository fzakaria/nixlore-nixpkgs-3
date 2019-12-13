From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Fri, 13 Dec 2019 15:25:19 +0000
Message-ID: <71328.rc357696931@nixpkgs.nixlore.dev>
In-Reply-To: <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev> <71328.patch.18a38433b773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#discussion_r357696931
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-namespaces.nix b/nixos/modules/tasks/network-namespaces.nix
> @@ -0,0 +1,26 @@
> [...]
> +      description = "Network Namespace: ${netns}";
> +      before = [ "network-pre.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = "${pkgs.iproute}/bin/ip netns add ${strings.escapeShellArg netns}";
> +        ExecStop = "${pkgs.iproute}/bin/ip netns del ${strings.escapeShellArg netns}";

According to the `ip-netns` manpage:

```
             It is possible to lose the physical device when it was moved
              to netns and then this netns was deleted with a running
              process:

                 $ ip netns add net0
                 $ ip link set dev eth0 netns net0
                 $ ip netns exec net0 SOME_PROCESS_IN_BACKGROUND
                 $ ip netns del net0

              and eth0 will appear in the default netns only after
              SOME_PROCESS_IN_BACKGROUND will exit or will be killed. To
              prevent this the processes running in net0 should be killed
              before deleting the netns:

                 $ ip netns pids net0 | xargs kill
                 $ ip netns del net0
```

Do you think it's necessary to document this in the module?
