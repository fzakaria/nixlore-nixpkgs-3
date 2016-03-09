From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Wed, 09 Mar 2016 04:11:26 +0000
Message-ID: <5409.c194106548@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-194106548
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds Today I tried configuring my Epson L355 wireless inkjet printer again.

First I used  `avahi-browse` to discover the printer. The avahi service worked only after setting 

```
services.avahi.hostName = "alocal"
```

Without explicitly setting `services.avahi.hostName` the avahi service failed with the error `Failed to create server: Invalid host name`. I also have

```
networking.hostName = "jrm.no-ip.org"
```

on my configuration.

I have got the following output from `avahi-browse`:

```
$ avahi-browse -a
+  wlan0 IPv4 EPSON L355 Series                             _printer._tcp        local
+  wlan0 IPv4 EPSON L355 Series                             _pdl-datastream._tcp local
+  wlan0 IPv4 EPSON L355 Series                             _http._tcp           local
+  wlan0 IPv4 EPSON L355 Series                             _scanner._tcp        local
```

but `avahi-browse` did not finished. After some minutes I killed it with `control-c`. I also got:

```
$ avahi-browse _printer._tcp -r
+  wlan0 IPv4 EPSON L355 Series                             _printer._tcp        local
=  wlan0 IPv4 EPSON L355 Series                             _printer._tcp        local
   hostname = [EPSON83498A.local]
   address = [192.168.1.129]
   port = [515]
   txt = ["note=" "adminurl=http://EPSON83498A.local.:80/" "qtotal=1" "rp=auto" "pdl=raw" "product=(EPSON L355 Series)" "usb_MDL=L355 Series" "usb_MFG=EPSON" "ty=EPSON L355 Series" "priority=50" "txtvers=1"]
```

In the web interface of the cup server I tried setting the printer. Cup offered the option

```
Discovered Network Printers:    EPSON L355 Series (EPSON EPSON L355 Series)
```

which translated to

```
Connection:     dnssd://EPSON%20L355%20Series._pdl-datastream._tcp.local/
```

and it did not work, giving the message `Unable to locate printer "EPSON83498A.local"` when printing a test page. In my router DNS server the printer is listed as `EPSON83498A`.
After trying many urls (`ipp://`, `htpp://`, etc ...) without success, I decided to look at the printer configuration in my Gentoo Linux system, which uses the url:

```
DeviceURI lpd://192.168.1.129:515/PASSTHRU
```

This url worked also on NixOS :)
 Why wasn't NixOS able to give the right url to configure my printer? Have I missed something? If I hadn't the printer setup in Gentoo Linux, I wouldn't be able to get it working on NixOS too.
