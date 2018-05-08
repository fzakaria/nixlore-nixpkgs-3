From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graylog: 2.4.3 -> 2.4.4
Date: Tue, 08 May 2018 20:18:28 +0000
Message-ID: <40133.c387529332@nixpkgs.nixlore.dev>
In-Reply-To: <40133@nixpkgs.nixlore.dev>
References: <40133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40133#issuecomment-387529332
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
result/bin/graylogctl start
Starting graylog-server ...
/nix/store/7rzlmlgzvwpvappi16z3nzrk5l6m6yi6-graylog-2.4.4/bin/.graylogctl-wrapped: line 60: log/graylog-server.log: No such file or directory
```

Is the default `LOG_FILE=${LOG_FILE:=log/graylog-server.log}`  intended to be a relative path? This fails if the `log` directory doesn't exist.
