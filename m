From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak SSL Certificate problem
Date: Sun, 15 Mar 2020 15:38:10 +0000
Message-ID: <82422.c599226171@nixpkgs.nixlore.dev>
In-Reply-To: <82422@nixpkgs.nixlore.dev>
References: <82422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82422#issuecomment-599226171
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'm running on i3 without a desktop manager and able to reproduce this on latest unstable (nixos-20.09pre216896.0729b8c55e0, flatpak 1.6.2).

Using Discord:

```
...
[Modules] Checking for host updates.
Error downloading with electron net: net::ERR_CERT_AUTHORITY_INVALID
Falling back to node net library..
[Modules] Host is up to date.
[Modules] Checking for module updates at https://discordapp.com/api/modules/stable/versions.json
Error downloading with electron net: net::ERR_ABORTED
Falling back to node net library..
[Modules] No module updates available.
[WebContents] did-fail-load -202 ERR_CERT_AUTHORITY_INVALID retry in 1000 ms
```

as well as Steam:

```
...
[0315/152328.895335:ERROR:nss_util.cc(283)] After loading Root Certs, loaded==false: /home/shazow/.pki/nssdb/libnssckbi.so: cannot open shared object file: No such file or directory
BuildCompleteAppOverviewChange: 385
RegisterForAppOverview 1: 20ms
RegisterForAppOverview 2: 21ms
[0315/152329.129678:ERROR:cert_verify_proc_nss.cc(1011)] CERT_PKIXVerifyCert for steam-chat.com failed err=-8172
[0315/152329.129963:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152329.163350:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152329.191193:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152329.193567:ERROR:frame_sink_video_capturer_impl.cc(206)] Invalid resolutions constraints: 0x0 must not be greater than 0x0; and also within media::limits.
[0315/152329.287605:ERROR:cert_verify_proc_nss.cc(1011)] CERT_PKIXVerifyCert for store.steampowered.com failed err=-8179
[0315/152329.287919:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152329.993134:ERROR:cert_verify_proc_nss.cc(1011)] CERT_PKIXVerifyCert for steamcdn-a.akamaihd.net failed err=-8179
[0315/152329.994069:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152330.068502:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -202
[0315/152336.699474:INFO:crash_reporting.cc(270)] Crash reporting enabled for process: renderer
[0315/152336.764430:ERROR:ssl_client_socket_impl.cc(935)] handshake failed; returned -1, SSL error code 1, net_error -20
```

My nixfiles are here if that's useful: https://github.com/shazow/nixfiles
