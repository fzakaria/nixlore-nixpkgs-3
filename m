From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/malloc: apply allocator settings to systemd units
Date: Thu, 30 May 2019 13:00:13 +0000
Message-ID: <62238.c497320679@nixpkgs.nixlore.dev>
In-Reply-To: <62238@nixpkgs.nixlore.dev>
References: <62238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62238#issuecomment-497320679
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this PR error worked authorization by openssh client. Used hardened profile.
Error:
```
client: must succeed: ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server true
server# [   15.777066] sshd[768]: Connection from 192.168.1.1 port 58912 on 192.168.1.2 port 22
server# [   15.914535] audit: type=1326 audit(1559221065.244:34): auid=4294967295 uid=498 gid=65534 ses=4294967295 subj==unconfined pid=769 comm="sshd" exe="/nix/store/bcnhzyllllhww9k8c9p3wv2rrxd03lhs-openssh-7.9p1/bin/sshd" sig=31 arch=c000003e syscall=10 compat=0 ip=0x7781139ec4b7 code=0x0
client# Connection reset by 192.168.1.2 port 22
client: exit status 255
client: output:
(0.06 seconds)
error: command `ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no -i privkey.snakeoil server true' did not succeed (exit code 255)
```
Checked with this script:
```
import ./make-test.nix ({ pkgs, ... }:

let inherit (import ./ssh-keys.nix pkgs)
      snakeOilPrivateKey snakeOilPublicKey;
in {
  name = "openssh";
  meta = with pkgs.stdenv.lib.maintainers; {
    maintainers = [ aszlig eelco ];
  };

  nodes = {

    server =
      { ... }:

      {
        nix.useSandbox = false;
        imports = [ ../modules/profiles/hardened.nix ];
        services.openssh = { enable = true; startWhenNeeded = false; };
        security.pam.services.sshd.limits =
          [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
        users.users.root.openssh.authorizedKeys.keys = [
          snakeOilPublicKey
        ];
      };

    client =
      { ... }: { };

  };

  testScript = ''
    startAll;

    my $key=`${pkgs.openssh}/bin/ssh-keygen -t ed25519 -f key -N ""`;

    $server->waitForUnit("sshd");

    subtest "manual-authkey", sub {
      $server->succeed("mkdir -m 700 /root/.ssh");
      $server->copyFileFromHost("key.pub", "/root/.ssh/authorized_keys");

      $client->succeed("mkdir -m 700 /root/.ssh");
      $client->copyFileFromHost("key", "/root/.ssh/id_ed25519");
      $client->succeed("chmod 600 /root/.ssh/id_ed25519");

      $client->waitForUnit("network.target");
      $client->succeed("ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'echo hello world' >&2");
      $client->succeed("ssh -o UserKnownHostsFile=/dev/null -o StrictHostKeyChecking=no server 'ulimit -l' | grep 1024");
    };

    subtest "configured-authkey", sub {
      $client->succeed("cat ${snakeOilPrivateKey} > privkey.snakeoil");
      $client->succeed("chmod 600 privkey.snakeoil");
      $client->succeed("ssh -o UserKnownHostsFile=/dev/null" .
                       " -o StrictHostKeyChecking=no -i privkey.snakeoil" .
                       " server true");
    };

  '';
})

```
