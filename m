From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: Bump all to newest
Date: Thu, 30 Jun 2016 22:11:49 +0000
Message-ID: <16575.c229803630@nixpkgs.nixlore.dev>
In-Reply-To: <16575@nixpkgs.nixlore.dev>
References: <16575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16575#issuecomment-229803630
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The node-exporter won't build for me because the megacli test fails:

```
=== RUN   TestMegaCliCollectorDoesntCrash
--- FAIL: TestMegaCliCollectorDoesntCrash (0.03s)
    megacli_test.go:93: fork/exec ./fixtures/megacli: no such file or directory
=== RUN   TestMemInfo
--- PASS: TestMemInfo (0.00s)
=== RUN   TestMemInfoNuma
--- PASS: TestMemInfoNuma (0.00s)
=== RUN   TestNetDevStats
--- PASS: TestNetDevStats (0.00s)
=== RUN   TestNetStats
--- PASS: TestNetStats (0.00s)
=== RUN   TestDefaultProcPath
--- PASS: TestDefaultProcPath (0.00s)
=== RUN   TestCustomProcPath
--- PASS: TestCustomProcPath (0.00s)
=== RUN   TestDefaultSysPath
--- PASS: TestDefaultSysPath (0.00s)
=== RUN   TestCustomSysPath
--- PASS: TestCustomSysPath (0.00s)
=== RUN   TestSockStats
--- PASS: TestSockStats (0.00s)
=== RUN   TestSystemdCollectorDoesntCrash
--- PASS: TestSystemdCollectorDoesntCrash (0.00s)
=== RUN   TestTCPStat
--- PASS: TestTCPStat (0.00s)
=== RUN   TestParseTextFiles
--- PASS: TestParseTextFiles (0.00s)
FAIL
exit status 1
FAIL    github.com/prometheus/node_exporter/collector   0.057s
builder for ‘/nix/store/rmcsw3370v30vwasbspydcpfkib1000w-go1.6-node_exporter-0.12.0.drv’ failed with exit code 1
error: build of ‘/nix/store/rmcsw3370v30vwasbspydcpfkib1000w-go1.6-node_exporter-0.12.0.drv’ failed
```

I investigated a bit, but not sure what's happening here.
