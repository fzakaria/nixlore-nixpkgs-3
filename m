From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: add support for netdata
Date: Fri, 20 Mar 2020 11:17:37 +0000
Message-ID: <82985.rc395572051@nixpkgs.nixlore.dev>
In-Reply-To: <82985.rc395533281@nixpkgs.nixlore.dev>
References: <82985@nixpkgs.nixlore.dev> <82985.rc395533281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82985#discussion_r395572051
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ioping/default.nix b/pkgs/tools/system/ioping/default.nix
> @@ -11,6 +11,12 @@ stdenv.mkDerivation rec {
>      sha256 = "10bv36bqga8sdifxzywzzpjil7vmy62psirz7jbvlsq1bw71aiid";
>    };
>  
> +  patches = [
> +    # Add support for netdata
> +    # https://github.com/koct9i/ioping/pull/41
> +    ./ioping-netdata.patch

In json format, ioping does not display information in realtime on the console, need stop the command with Ctrl-С
With `--json`
```
^C[{
  "timestamp": 1584703006.333827,
  "target": {
    "path": "/etc/netdata",
    "fstype": "ext3",
    "device": "/dev/vdb2",
    "device_size": 16833728512
  },
  "stat": {
    "count": 7,
    "size": 28672,
    "time": 1637991,
    "iops": 4273.527754,
    "bps": 17504370,
    "min": 197241,
    "avg": 233999,
    "max": 276297,
    "mdev": 32190
  },
  "load": {
    "count": 8,
    "size": 32768,
    "time": 7216097728,
    "iops": 1.108632,
    "bps": 4541
  }
}]
Time: 0h:00m:07s
```
With `-N`
```
ioping: round interval to 1 seconds
CHART 'ioping./etc/netdata_4 KiB_read_latency' '' 'Read Latency for /etc/netdata' microseconds '/etc/netdata' ioping.latency line 110030 1 '' ioping.plugin
DIMENSION latency '' absolute 1 1000
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 0
SET latency 154961
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 1000268
SET latency 275181
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 999967
SET latency 259529
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 999942
SET latency 187462
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 1000046
SET latency 229618
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 999992
SET latency 194846
END
BEGIN 'ioping./etc/netdata_4 KiB_read_latency' 999943
SET latency 191868
END
^C
--- /etc/netdata (ext3 /dev/vdb2 15.7 GiB) ioping statistics ---
6 requests completed in 1.34 ms, 24 KiB read, 4.48 k iops, 17.5 MiB/s
generated 7 requests in 6.43 s, 28 KiB, 1 iops, 4.35 KiB/s
min/avg/max/mdev = 187.5 us / 223.1 us / 275.2 us / 34.5 us
Time: 0h:00m:07s
```
