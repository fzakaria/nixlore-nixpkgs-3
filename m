From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager display not working
Date: Sat, 12 Dec 2015 17:26:21 +0000
Message-ID: <11643.c164170070@nixpkgs.nixlore.dev>
In-Reply-To: <11643@nixpkgs.nixlore.dev>
References: <11643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11643#issuecomment-164170070
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, just tried it as you mentioned it, and I can't get a new virtual machine set up. The error is as follows: 

```
Unable to complete install: 'internal error: process exited while connecting to monitor: ((null):22923): Spice-Warning **: reds.c:2454:reds_init_socket: reds_init_socket: binding socket to 127.0.0.1:5900 failed
2015-12-12T17:23:34.094143Z qemu-system-x86_64: failed to initialize spice server
'

Traceback (most recent call last):
  File "/nix/store/qfy2b7sr89z3bic9bnjna6wk9g19sqmd-virt-manager-1.2.1/share/virt-manager/virtManager/asyncjob.py", line 89, in cb_wrapper
    callback(asyncjob, *args, **kwargs)
  File "/nix/store/qfy2b7sr89z3bic9bnjna6wk9g19sqmd-virt-manager-1.2.1/share/virt-manager/virtManager/create.py", line 1873, in do_install
    guest.start_install(meter=meter)
  File "/nix/store/qfy2b7sr89z3bic9bnjna6wk9g19sqmd-virt-manager-1.2.1/share/virt-manager/virtinst/guest.py", line 414, in start_install
    noboot)
  File "/nix/store/qfy2b7sr89z3bic9bnjna6wk9g19sqmd-virt-manager-1.2.1/share/virt-manager/virtinst/guest.py", line 478, in _create_guest
    dom = self.conn.createLinux(start_xml or final_xml, 0)
  File "/nix/store/2b8p1br4iz7l2g3cys4iv1dbxakvvxl4-libvirt-python-1.2.19/lib/python2.7/site-packages/libvirt.py", line 3598, in createLinux
    if ret is None:raise libvirtError('virDomainCreateLinux() failed', conn=self)
libvirtError: internal error: process exited while connecting to monitor: ((null):22923): Spice-Warning **: reds.c:2454:reds_init_socket: reds_init_socket: binding socket to 127.0.0.1:5900 failed
2015-12-12T17:23:34.094143Z qemu-system-x86_64: failed to initialize spice server
```
