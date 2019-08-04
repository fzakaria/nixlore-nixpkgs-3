From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson es-60W scanner support
Date: Sun, 04 Aug 2019 09:32:33 +0000
Message-ID: <64985.c517988000@nixpkgs.nixlore.dev>
In-Reply-To: <64985@nixpkgs.nixlore.dev>
References: <64985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64985#issuecomment-517988000
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[thedavidmeister@nixos:~/nixpkgs]$ sudo scanimage -L
[sudo] password for thedavidmeister: 
Sorry, try again.
[sudo] password for thedavidmeister: 
Created directory: /var/lib/net-snmp
Created directory: /var/lib/net-snmp/mib_indexes
device `v4l:/dev/video0' is a Noname BisonCam, NB Pro: BisonCam, NB  virtual device

```

```
[thedavidmeister@nixos:~/nixpkgs]$ sane-find-scanner 

  # sane-find-scanner will now attempt to detect your scanner. If the
  # result is different from what you expected, first make sure your
  # scanner is powered up and properly connected to your computer.

  # No SCSI scanners found. If you expected something different, make sure that
  # you have loaded a kernel SCSI driver for your SCSI adapter.
  # Also you need support for SCSI Generic (sg) in your operating system.
  # If using Linux, try "modprobe sg".

could not open USB device 0x1d6b/0x0003 at 002:001: Access denied (insufficient permissions)
could not open USB device 0x5986/0x112d at 001:003: Access denied (insufficient permissions)
could not open USB device 0x046d/0xc52b at 001:002: Access denied (insufficient permissions)
could not fetch string descriptor: Pipe error
found USB scanner (vendor=0x04b8, product=0x016e [Epson ES-60W]) at libusb:001:007
could not open USB device 0x8087/0x0a2b at 001:005: Access denied (insufficient permissions)
could not open USB device 0x06cb/0x0078 at 001:004: Access denied (insufficient permissions)
could not open USB device 0x1d6b/0x0002 at 001:001: Access denied (insufficient permissions)
  # Your USB scanner was (probably) detected. It may or may not be supported by
  # SANE. Try scanimage -L and read the backend's manpage.

  # Not checking for parallel port scanners.

  # Most Scanners connected to the parallel port or other proprietary ports
  # can't be detected by this program.

  # You may want to run this program as root to find all devices. Once you
  # found the scanner devices, be sure to adjust access permissions as
  # necessary.

[thedavidmeister@nixos:~/nixpkgs]$ 

```

```
[thedavidmeister@nixos:~/nixpkgs]$ sudo sane-find-scanner 

  # sane-find-scanner will now attempt to detect your scanner. If the
  # result is different from what you expected, first make sure your
  # scanner is powered up and properly connected to your computer.

  # No SCSI scanners found. If you expected something different, make sure that
  # you have loaded a kernel SCSI driver for your SCSI adapter.
  # Also you need support for SCSI Generic (sg) in your operating system.
  # If using Linux, try "modprobe sg".

could not fetch string descriptor: Pipe error
found USB scanner (vendor=0x04b8, product=0x016e [Epson ES-60W]) at libusb:001:007
found USB scanner (vendor=0x06cb, product=0x0078) at libusb:001:004
  # Your USB scanner was (probably) detected. It may or may not be supported by
  # SANE. Try scanimage -L and read the backend's manpage.

  # Not checking for parallel port scanners.

  # Most Scanners connected to the parallel port or other proprietary ports
  # can't be detected by this program.

[thedavidmeister@nixos:~/nixpkgs]$ 
```

this is pretty suss, i'm seeing if there's some obvious permissions issue
