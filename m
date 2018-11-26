From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Mon, 26 Nov 2018 19:07:31 +0000
Message-ID: <49534.c441758813@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-441758813
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

( Related: https://github.com/NixOS/nixpkgs/commit/788c5195f36fe101ecbf016137e017655063bc6b , by the way) 


@Mic92 I don't see how the new shipped `udev` rules would aid  in container detection. Afaik
that has nothing to do with udev but instead with  the `ConditionVirtualization` stuff in systemd. 

```
man systemd.network
       Virtualization=
           Checks whether the system is executed in a virtualized environment and optionally test whether it is a specific implementation. See
           "ConditionVirtualization=" in systemd.unit(5) for details.

```
```
man systemd.unit

           ConditionVirtualization= may be used to check whether the system is executed in a virtualized environment and optionally test whether it
           is a specific implementation. Takes either boolean value to check if being executed in any virtualized environment, or one of vm and
           container to test against a generic type of virtualization solution, or one of qemu, kvm, zvm, vmware, microsoft, oracle, xen, bochs,
           uml, bhyve, qnx, openvz, lxc, lxc-libvirt, systemd-nspawn, docker, rkt to test against a specific implementation, or private-users to
           check whether we are running in a user namespace. See systemd-detect-virt(1) for a full list of known virtualization technologies and
           their identifiers. If multiple virtualization technologies are nested, only the innermost is considered. The test may be negated by
           prepending an exclamation mark.

```

What exactly is currently broken in matching on containers in networkd and what makes
you think it has to do with `udev`?
