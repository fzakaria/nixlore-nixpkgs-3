From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Update from 1.2.19 to 1.3.0
Date: Mon, 04 Jan 2016 14:20:38 +0000
Message-ID: <12051.c168689091@nixpkgs.nixlore.dev>
In-Reply-To: <12051@nixpkgs.nixlore.dev>
References: <12051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12051#issuecomment-168689091
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, this broke the build (link) on Darwin :smile: (which I just got working last week! :expressionless:)

Here's an excerpt from the failed build:

```
...
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_0.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_1.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_2.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V3_1.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_2_20.lo
  CC       remote/libvirt_driver_remote_la-remote_protocol.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_3.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_V4_3_4.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_common.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_network.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_blockjob.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_capabilities.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_command.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_domain.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_agent.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_cgroup.lo
  CC       vbox/libvirt_driver_vbox_impl_la-vbox_storage.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_hostdev.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_hotplug.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_conf.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_process.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_migration.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_monitor_json.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_driver.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_interface.lo
  CC       secret/libvirt_driver_secret_la-secret_driver.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_monitor_text.lo
  CC       storage/libvirt_driver_storage_impl_la-storage_driver.lo
  CC       qemu/libvirt_driver_qemu_impl_la-qemu_monitor.lo
  CC       storage/libvirt_driver_storage_impl_la-storage_backend.lo
  CC       storage/libvirt_driver_storage_impl_la-storage_backend_fs.lo
  CC       storage/libvirt_driver_storage_impl_la-storage_backend_scsi.lo
  CCLD     libvirt_util.la
  CCLD     libvirt_conf.la
  CCLD     libvirt_cpu.la
/nix/store/7fi5j0hhb60arwrjk3cvl3ai6g7kydza-cctools-port-862/bin/ranlib: file: .libs/libvirt_util.a(libvirt_util_la-viratomic.o) has no symbols
ranlib: file: .libs/libvirt_util.a(libvirt_util_la-viratomic.o) has no symbols
  CCLD     libvirt_driver_test.la
  CCLD     libvirt-net-rpc-client.la
  CCLD     libvirt-net-rpc-server.la
  CCLD     libvirt-net-rpc.la
  CCLD     libvirt_driver_phyp.la
  CCLD     libvirt_driver_vmware.la
  CCLD     libvirt_driver_esx.la
  CCLD     libvirt_security_manager.la
  CCLD     libvirt_driver_access.la
  CCLD     lockd.la
  CCLD     libvirt_driver_vbox_impl.la
  CCLD     libvirt_driver.la
  CCLD     libvirt_driver_qemu_impl.la
  CCLD     libvirt_driver_secret.la
  CCLD     libvirt_driver_storage_impl.la
  CCLD     libvirt_iohelper
  CCLD     virtlockd
  CCLD     virtlogd
  CCLD     libvirt_driver_remote.la
  CCLD     libvirt_vmx.la
Undefined symbols for architecture x86_64:
  "_xdr_uint64_t", referenced from:
      _xdr_virLogManagerProtocolLogFilePosition in virtlogd-log_protocol.o
      _xdr_virLogManagerProtocolDomainOpenLogFileRet in virtlogd-log_protocol.o
      _xdr_virLogManagerProtocolDomainGetLogFilePositionRet in virtlogd-log_protocol.o
      _xdr_virLogManagerProtocolDomainReadLogFileArgs in virtlogd-log_protocol.o
ld: symbol(s) not found for architecture x86_64
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
```
