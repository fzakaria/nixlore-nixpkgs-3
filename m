From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Apache httpd NixOS module can no longer serve up content from the store
Date: Thu, 05 Jan 2017 18:41:21 +0000
Message-ID: <21684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21684
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back in the day, we had a super-cute example in the manual that served up valgrind documentation with something like the following configuration:

```nix
{ pkgs, ... }:

{
  services.httpd = {
    enable = true;
    adminAddr = "test@example.org";
    documentRoot = "${pkgs.valgrind}/share/doc/valgrind/html";
  };
  networking.firewall.allowedTCPPorts = [ 80 ];
}
```

Now something appears to have changed in the httpd module that causes httpd to fail at startup:

```
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal systemd[1]: Starting Apache HTTPD...
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal httpd-pre-start[3259]: mkdir: cannot create directory ‘/nix/store/ns640dwilpd8d8irlc5mycc661gyan02-valgrind-3.11.0/share’: Read-only file system
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal systemd[1]: httpd.service: Control process exited, code=exited status=1
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal systemd[1]: Failed to start Apache HTTPD.
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal systemd[1]: httpd.service: Unit entered failed state.
Jan 05 18:19:12 ip-172-29-89-171.ec2.internal systemd[1]: httpd.service: Failed with result 'exit-code'.
Jan 05 18:19:17 ip-172-29-89-171.ec2.internal systemd[1]: httpd.service: Service hold-off time over, scheduling restart.
Jan 05 18:19:17 ip-172-29-89-171.ec2.internal systemd[1]: Stopped Apache HTTPD.
```

I see a few instances of other people encountering this but no obvious fix: https://groups.google.com/forum/#!topic/nixops-users/vDE67k480uM and https://github.com/NixOS/nixops/issues/391

I'm guessing someone added a wrapper to httpd that tries to modify the `documentRoot` directory? That seems unfortunate, and I love to serve up content from the store (so I can build it with nix and revert/restore like I do with everything else).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21684
