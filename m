From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.3 -> 0.4.4
Date: Thu, 16 Aug 2018 22:50:59 +0000
Message-ID: <45144.c413707662@nixpkgs.nixlore.dev>
In-Reply-To: <45144@nixpkgs.nixlore.dev>
References: <45144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45144#issuecomment-413707662
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej @rnhmjoj I would appreciate if you can look at this. when running scc gui, I get this error message at some point. I don't have the hardware to do proper testing.
```
Traceback (most recent call last):
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/bin/..scc-daemon-wrapped-wrapped", line 37, in <module>
    main()
  File "/nix/store/wcgg4rb4blmp7ypqqTraceback (most recent call last):
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/bin/..scc-daemon-wrapped-wrapped", line 37, in <module>
    main()
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/bin/..scc-daemon-wrapped-wrapped", line 16, in main
    daemon = SCCDaemon(get_pid_file(), get_daemon_socket())
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/sccdaemon.py", line 48, in __init__
    self.dev_monitor = create_device_monitor(self)
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/device_monitor.py", line 279, in create_device_monitor
    m = Eudev().monitor(subclass=DeviceMonitor)
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/lib/eudevmonitor.py", line 31, in __init__
    assert find_library(self.LIB_NAME), self.LIB_NAME + "library not found"
AssertionError: udevlibrary not founds6sihwvwi77282m-sc-controller-0.4.3/bin/..scc-daemon-wrapped-wrapped", line 16, in main
    daemon = SCCDaemon(get_pid_file(), get_daemon_socket())
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/sccdaemon.py", line 48, in __init__
    self.dev_monitor = create_device_monitor(self)
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/device_monitor.py", line 279, in create_device_monitor
    m = Eudev().monitor(subclass=DeviceMonitor)
  File "/nix/store/wcgg4rb4blmp7ypqqs6sihwvwi77282m-sc-controller-0.4.3/lib/python2.7/site-packages/scc/lib/eudevmonitor.py", line 31, in __init__
    assert find_library(self.LIB_NAME), self.LIB_NAME + "library not found"
AssertionError: udevlibrary not found

```
