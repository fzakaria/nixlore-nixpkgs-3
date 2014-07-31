From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon ec2: Make fetch-ec2-data more robust
Date: Thu, 31 Jul 2014 00:24:22 +0000
Message-ID: <3406.c50698856@nixpkgs.nixlore.dev>
In-Reply-To: <3406@nixpkgs.nixlore.dev>
References: <3406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3406#issuecomment-50698856
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, `--connect-timeout` doesn't help. I used a timeout of 20, but curl seems to fail immediately and not retry:

```
Jul 31 00:16:00 localhost fetch-ec2-data-start[2041]: setting host name...
Jul 31 00:16:00 localhost fetch-ec2-data-start[2041]: curl: (7) Couldn't connect to server
Jul 31 00:16:00 localhost fetch-ec2-data-start[2041]: localhost
Jul 31 00:16:00 localhost fetch-ec2-data-start[2041]: obtaining SSH key...
Jul 31 00:16:00 localhost fetch-ec2-data-start[2041]: curl: (7) Couldn't connect to server
Jul 31 00:16:00 localhost systemd[1]: fetch-ec2-data.service: main process exited, code=exited, status=7/NOTRUNNING
Jul 31 00:16:00 localhost systemd[1]: Failed to start Fetch EC2 Data.
Jul 31 00:16:00 localhost systemd[1]: Unit fetch-ec2-data.service entered failed state.
```

You can also see that curl doesn't retry if the host is up but the port is closed (example from my laptop, which doesn't run a http server):

```
$ curl --connect-timeout 10 --retry 3 -v http://localhost/
* Hostname was NOT found in DNS cache
*   Trying 127.0.0.1...
* connect to 127.0.0.1 port 80 failed: Connection refused
* Failed to connect to localhost port 80: Connection refused
* Closing connection 0
curl: (7) Failed to connect to localhost port 80: Connection refused
```
