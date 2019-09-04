From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.16.0 -> 1.17.0
Date: Wed, 04 Sep 2019 01:14:30 +0000
Message-ID: <68048.r283334267@nixpkgs.nixlore.dev>
In-Reply-To: <68048@nixpkgs.nixlore.dev>
References: <68048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68048#pullrequestreview-283334267
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executable seems to work
leaf package

Outside the scope of this PR, but the default behavior seems odd
```
$ ./results/netdata/bin/netdata
2019-09-03 18:12:16: netdata INFO  : MAIN : CONFIG: cannot load user config '/etc/netdata/netdata.conf'. Will try the stock version.
2019-09-03 18:12:16: netdata INFO  : MAIN : CONFIG: cannot load stock config '/nix/store/ill6s9gjjj817vnvvna9c6x6csjpd3kc-netdata-1.17.0/lib/netdata/conf.d/netdata.conf'. Running with internal defaults.
2019-09-03 18:12:16: netdata FATAL : MAIN :Cannot cd to directory '/etc/netdata' # : No such file or directory

2019-09-03 18:12:16: netdata INFO  : MAIN : EXIT: netdata prepares to exit with code 1...
2019-09-03 18:12:16: netdata INFO  : MAIN : EXIT: cleaning up the database...
2019-09-03 18:12:16: netdata INFO  : MAIN : Cleaning up database [0 hosts(s)]...
2019-09-03 18:12:16: netdata INFO  : MAIN : EXIT: all done - netdata is now exiting - bye bye...
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
