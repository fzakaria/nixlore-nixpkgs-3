From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.18.1 -> 1.19.0
Date: Sun, 08 Dec 2019 08:15:06 +0000
Message-ID: <75173.c562923155@nixpkgs.nixlore.dev>
In-Reply-To: <75173@nixpkgs.nixlore.dev>
References: <75173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75173#issuecomment-562923155
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek, if build package with the $ out / var folder, the service does not work:
```
netdata # [    9.578588] netdata[644]: SIGNAL: Not enabling reaper
netdata # [    9.581045] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : SIGNAL: Not enabling reaper
netdata # [    9.588671] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot open file '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/log/netdata/debug.log'. Leaving 1 to its default. (errno 30, Read-only file system)
netdata # [    9.597320] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot open file '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/log/netdata/error.log'. Leaving 2 to its default. (errno 30, Read-only file system)
netdata # [    9.605245] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot open file '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/log/netdata/access.log'. Leaving -1 to its default. (errno 30, Read-only file system)
netdata # [    9.614230] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : resources control: allowed file descriptors: soft = 30000, max = 30000
netdata # [    9.622351] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : Adjusted my Out-Of-Memory (OOM) score from 0 to 1000.
netdata # [    9.625064] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : Adjusted netdata scheduling policy to idle (5), with priority 0.
netdata # [    9.631192] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : Running with process scheduling policy 'idle'
netdata # [    9.634213] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot chown '/run/netdata/netdata.pid' to 999:65534 (errno 1, Operation not permitted)
netdata # [    9.644229] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot fchown() fd 6. (errno 1, Operation not permitted)
netdata # [    9.646016] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot switch to user's netdata group (gid: 65534). (errno 1, Operation not permitted)
netdata # [    9.655189] netdata[644]: 2019-12-08 07:56:56: netdata ERROR : MAIN : Cannot become user 'netdata'. Continuing as we are.
netdata # [    9.656877] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : netdata started on pid 644.
netdata # [    9.663378] netdata[644]: 2019-12-08 07:56:56: netdata INFO  : MAIN : Executing /nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/libexec/netdata/plugins.d/system-info.sh
netdata # [    9.666232] netdata[644]: Cannot open file '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/log/netdata/debug.log'. Leaving 1 to its default.
netdata # [   10.126122] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_NAME="NixOS"
netdata # [   10.130427] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_ID=nixos
netdata # [   10.133507] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_ID_LIKE=unknown
netdata # [   10.143246] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_VERSION=20.03.git.134df38 (Markhor)
netdata # [   10.148264] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_VERSION_ID=20.03.git.134df38
netdata # [   10.158486] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_OS_DETECTION=/etc/os-release[   10.259510] NET: Registered protocol family 17
netdata # [   10.172689] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_KERNEL_NAME=Linux
netdata # [   10.184082] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_KERNEL_VERSION=4.19.88
netdata # [   10.191499] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_ARCHITECTURE=x86_64
netdata # [   10.197345] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_VIRTUALIZATION=kvm
netdata # [   10.204113] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_VIRT_DETECTION=systemd-detect-virt
netdata # [   10.213080] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_CONTAINER=none
netdata # [   10.222301] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : NETDATA_SYSTEM_CONTAINER_DETECTION=systemd-detect-virt
netdata # [   10.226322] netdata[644]: 2019-12-08 07:56:57: netdata ERROR : MAIN : Cannot open the file /nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/lib/netdata/health.silencers.json (errno 2, No such file or directory)
netdata # [   10.240281] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : CONFIG: cannot load user config '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/etc/netdata/stream.conf'. Will try stock config.
netdata # [   10.249735] netdata[644]: 2019-12-08 07:56:57: netdata FATAL : MAIN :Cannot create unique machine id file '/nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/var/lib/netdata/registry/netdata.public.unique.id'. Please fix this. # : Read-only file system
netdata # [   10.264026] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : /nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/libexec/netdata/plugins.d/anonymous-statistics.sh 'FATAL' 'netdata:MAIN' '0321@registry/r:registry_get_th/30'
netdata: must succeed: curl --fail http://localhost:19999/
netdata # [   10.398022] netdata[644]: 2019-12-08 07:56:57: netdata ERROR : MAIN : child pid 676 exited with code 6.
netdata # [   10.402141] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : EXIT: netdata prepares to exit with code 1...
netdata # [   10.409292] netdata[644]: 2019-12-08 07:56:57: netdata INFO  : MAIN : /nix/store/rjxximhk6dsxc21apchd9hqgxff3cbmq-netdata-1.19.0/libexec/netdata/plugins.d/anonymous-statistics.sh 'EXIT' 'ERROR' '-'
```
