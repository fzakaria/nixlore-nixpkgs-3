From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.ssh not working after 19.09 upgrade
Date: Sat, 26 Oct 2019 20:22:18 +0000
Message-ID: <72048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72048
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`boot.initrd.network.ssh` is not working after I upgraded to 19.09.
It was working the night before I upgraded, which was 3 days ago.

**To Reproduce**
I configure my server like this
```
boot.initrd.network.enable = true;
boot.initrd.availableKernelModules = ["e1000e" ];
boot.initrd.network.ssh = {
  enable = true;
  port = 23;
  authorizedKeys = [ (toString <assets/ssh/card_rsa.pub>) ];
  hostECDSAKey = <secrets/init-ssh/host_ecdsa_key>;
};
```
When I try to login I get this error:
```
 ssh root@192.168.178.58 -p 23 -v -i ~/.ssh/card_rsa.pub
OpenSSH_7.9p1, OpenSSL 1.1.1d  10 Sep 2019
debug1: Reading configuration data /home/palo/.ssh/config
debug1: /home/palo/.ssh/config line 58: Applying options for *
debug1: Reading configuration data /etc/ssh/ssh_config
debug1: /etc/ssh/ssh_config line 5: Applying options for *
debug1: Control socket "/home/palo/.ssh/master-root@192.168.178.58:23" does not exist
debug1: Connecting to 192.168.178.58 [192.168.178.58] port 23.
debug1: Connection established.
debug1: identity file /home/palo/.ssh/card_rsa.pub type 0
debug1: identity file /home/palo/.ssh/card_rsa.pub-cert type -1
debug1: Local version string SSH-2.0-OpenSSH_7.9
debug1: Remote protocol version 2.0, remote software version dropbear_2019.78
debug1: no match: dropbear_2019.78
debug1: Authenticating to 192.168.178.58:23 as 'root'
debug1: SSH2_MSG_KEXINIT sent
debug1: SSH2_MSG_KEXINIT received
debug1: kex: algorithm: curve25519-sha256
debug1: kex: host key algorithm: ecdsa-sha2-nistp256
debug1: kex: server->client cipher: aes128-ctr MAC: hmac-sha2-256 compression: none
debug1: kex: client->server cipher: aes128-ctr MAC: hmac-sha2-256 compression: none
debug1: expecting SSH2_MSG_KEX_ECDH_REPLY
debug1: Server host key: ecdsa-sha2-nistp256 SHA256:mcs/u39iLRo49yg/r3NgUVWdnBBdxfFk37N92Tpt9Oo
debug1: Host '[192.168.178.58]:23' is known and matches the ECDSA host key.
debug1: Found key in /home/palo/.ssh/known_hosts:7
debug1: rekey after 4294967296 blocks
debug1: SSH2_MSG_NEWKEYS sent
debug1: expecting SSH2_MSG_NEWKEYS
debug1: SSH2_MSG_NEWKEYS received
debug1: rekey after 4294967296 blocks
debug1: Will attempt key: /home/palo/.ssh/card_rsa.pub RSA SHA256:UHNESCCYFs0QP1+d3DeaYR1C1Qp17QXaCCROabIfdlU explicit agent
debug1: SSH2_MSG_SERVICE_ACCEPT received
debug1: Authentications that can continue: publickey
debug1: Next authentication method: publickey
debug1: Offering public key: /home/palo/.ssh/card_rsa.pub RSA SHA256:UHNESCCYFs0QP1+d3DeaYR1C1Qp17QXaCCROabIfdlU explicit agent
debug1: Authentications that can continue: publickey
debug1: No more authentication methods to try.
root@192.168.178.58: Permission denied (publickey).
```
I tried to use `boot.initrd.secrets` to copy the key, because I checked
`nixos-option boot.initrd.network.postCommands` and it shows me
`echo '/var/src/assets/ssh/card_rsa.pub' >> /root/.ssh/authorized_keys`
which is strange, because `/var/src/assets/ssh/card_rsa.pub` will only exist,
once the I decrypt '/' which I is the goal of the whole ssh operation in initrd.

**Expected behavior**
I expect that the login works, like it did the night before I
switched from 19.03 to 19.09.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
error: attribute 'nixpkgs' in selection path 'nixpkgs.nix-info' not found
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - pkgs.dropbear
# a list of nixos modules affected by the problem
module:
  - boot.initrd.network
  - boot.initrd.network.ssh

```
cc @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72048
