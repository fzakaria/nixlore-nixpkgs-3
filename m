From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] FOSS FPGA toolchain: bump versions and enable tests
Date: Fri, 27 Sep 2019 15:24:00 +0000
Message-ID: <68107.c535985893@nixpkgs.nixlore.dev>
In-Reply-To: <68107@nixpkgs.nixlore.dev>
References: <68107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68107#issuecomment-535985893
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests should be passing now, including on Darwin, and Glasgow's tests should now run successfully too, thanks to some more version bumps. Having now received my Glasgow revC1, I can confirm that the toolchain works end-to-end :)

```
[emily@yukari:~/src/nixpkgs]$ sudo glasgow run benchmark
Please touch the device.
I: g.device.hardware: building bitstream ID a92c784613f4e3ff9d79b5a993b0ef4b
I: g.cli: running handler for applet 'benchmark'
I: g.applet.internal.benchmark: running benchmark mode source for 8.000 MiB
I: g.applet.internal.benchmark: mode source: 43.18 MiB/s (345.47 Mb/s)
I: g.applet.internal.benchmark: running benchmark mode sink for 8.000 MiB
I: g.applet.internal.benchmark: mode sink: 38.17 MiB/s (305.36 Mb/s)
I: g.applet.internal.benchmark: running benchmark mode loopback for 8.000 MiB
I: g.applet.internal.benchmark: mode loopback: 44.33 MiB/s (354.64 Mb/s)
I: g.applet.internal.benchmark: running benchmark mode latency for 8.000 MiB
I: g.applet.internal.benchmark: mode latency: 457.55 µs stddev: 111.84 µs
```
