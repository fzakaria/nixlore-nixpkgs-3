From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Sun, 20 Oct 2019 13:13:00 +0000
Message-ID: <71291.c544251039@nixpkgs.nixlore.dev>
In-Reply-To: <71291@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#issuecomment-544251039
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume the rebuilds are mostly triggered due to changes in master not yet in the binary caches. I built locally, however it seems the acme test still fails:
```
letsencrypt: waiting for unit ‘boulder.service’
letsencrypt: running command: systemctl --no-pager show "boulder.service"
letsencrypt# [   20.132153] boulder-wfe[1054]: E130517 boulder-wfe [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9095 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9095: connect: connection refused". Reconnecting...
letsencrypt# [   20.142004] boulder-ra[1051]: [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9095 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9095: connect: connection refused". Reconnecting...
letsencrypt# [   20.150071] boulder-ra[1051]: E130517 boulder-ra [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9095 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9095: connect: connection refused". Reconnecting...
letsencrypt# [   20.162620] boulder-ra[1051]: E130517 boulder-ra [AUDIT] grpc: failed dns A record lookup due to lookup akamai-purger.boulder: no such host.
letsencrypt# [   20.171716] boulder-ra[1051]: 
letsencrypt# [   20.198306] boulder-va[1053]: I130517 boulder-va Versions: boulder-va=(Unspecified Unspecified) Golang=(go1.13.1) BuildHost=(Unspecified)
letsencrypt# [   20.235535] systemd[1]: boulder-ct-test-srv.service: Service RestartSec=100ms expired, scheduling restart.
letsencrypt# [   20.262763] boulder-ca[1050]: I130517 boulder-ca Versions: boulder-ca=(Unspecified Unspecified) Golang=(go1.13.1) BuildHost=(Unspecified)
letsencrypt# [   20.280948] boulder-ca[1050]: I130517 boulder-ca loading hostname policy, sha256: 66fb49722da7f9923f9d0c3aaebd87aea4a3c35457ee8b5fae59ebdc32d140dc
letsencrypt# [   20.292783] boulder-ca[1050]: E130517 boulder-ca [AUDIT] Couldn't load private key: pkcs11key: problem making Key: unable to load PKCS#11 module from "/usr/local/lib/libpkcs11-proxy.so"
letsencrypt: exit status 0
(0.23 seconds)
letsencrypt: running command: systemctl list-jobs --full 2>&1
letsencrypt# [   20.307738] boulder-publisher[1058]: E130517 boulder-publisher [AUDIT] grpc: Server.Serve failed to complete security handshake from "127.0.0.1:57344": EOF
letsencrypt# [   20.360670] l946djg27j24q41xxbiglglbb8d5a2y2-unit-script-boulder-boulder-publisher-start[1059]: Connection to 127.0.0.1 9091 port [tcp/xmltec-xmlmail] succeeded!
letsencrypt# [   20.391749] boulder-wfe[1054]: [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9095 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9095: connect: connection refused". Reconnecting...
letsencrypt: exit status 0
(0.06 seconds)
letsencrypt: running command: systemctl --no-pager show "boulder.service"
letsencrypt# [   20.408730] boulder-ra[1051]: E130517 boulder-ra [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9093 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9093: connect: connection refused". Reconnecting...
letsencrypt# [   20.416146] systemd[1]: boulder-ct-test-srv.service: Scheduled restart job, restart counter is at 1.
letsencrypt# [   20.424939] boulder-ca[1050]: Couldn't load private key: pkcs11key: problem making Key: unable to load PKCS#11 module from "/usr/local/lib/libpkcs11-proxy.so"
letsencrypt# [   20.432282] boulder-ra[1051]: [AUDIT] grpc: failed dns A record lookup due to lookup akamai-purger.boulder: no such host.
letsencrypt# [   20.437100] systemd[1]: Stopped Boulder ACME Component (ct-test-srv).
letsencrypt# [   20.444973] boulder-publisher[1058]: [AUDIT] grpc: Server.Serve failed to complete security handshake from "127.0.0.1:57344": EOF
letsencrypt# [   20.459699] systemd[1]: Started Boulder ACME Component (ct-test-srv).
letsencrypt# [   20.478797] boulder-ca[1050]: [AUDIT] Couldn't load private key: pkcs11key: problem making Key: unable to load PKCS#11 module from "/usr/local/lib/libpkcs11-proxy.so"
letsencrypt# [   20.492048] systemd[1]: Started Wait For Port 9091 (boulder-publisher).
letsencrypt# [   20.500577] ct-test-srv[1172]: 2019/10/20 13:05:18 open : no such file or directory
letsencrypt# [   20.508170] boulder-ra[1051]: [AUDIT] grpc: addrConn.createTransport failed to connect to {127.0.0.1:9093 0  <nil>}. Err :connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:9093: connect: connection refused". Reconnecting...
letsencrypt# [   20.520235] systemd[1]: Started Boulder ACME Component (ocsp-updater).
letsencrypt# [   20.527130] systemd[1]: Startup finished in 4.788s (kernel) + 15.260s (userspace) = 20.049s.
```
There seems to be multiple issues, `builder-ca` trying to load `/usr/local/lib/libpkcs11-proxy.so`, `boulder-ra` trying to lookup `akamai-purger.boulder`, `boulder-ra` trying to connect to `127.0.0.1:9093`, `boulder-wfe` trying to connect to `127.0.0.1:9095`…
