From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] targetcli: 2.1.fb49 -> 2.1.51
Date: Fri, 15 Nov 2019 09:39:26 +0000
Message-ID: <67749.c554287331@nixpkgs.nixlore.dev>
In-Reply-To: <67749@nixpkgs.nixlore.dev>
References: <67749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67749#issuecomment-554287331
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails on x64 nixos for me :(

```
client # [  256.637003] systemd[1]: Reached target Multi-User System.
client # [  256.669568] systemd[1]: Startup finished in 1min 10.998s (kernel) + 3min 5.582s (userspace) = 4min 16.581s.
client: waiting for success: ping -c 1 server
(0.58 seconds)
client: must succeed: iscsistart -i iqn.2004-01.org.nixos:initiator -t iqn.2004-01.org.nixos:target -g 1 -a server
client # [  259.585977] Loading iSCSI transport class v2.0-870.
client # iscsistart: version 2.0-878
client # [  260.640047] iscsi: registered transport (tcp)
client # iscsistart: initiator reported error (15 - session exists)
client # [  261.415787] scsi host2: iSCSI Initiator over TCP/IP
client # [  261.688013]  connection1:0: detected conn error (1011)
client: output: iscsistart: Logging into iqn.2004-01.org.nixos:target server:3260,1

error: command `iscsistart -i iqn.2004-01.org.nixos:initiator -t iqn.2004-01.org.nixos:target -g 1 -a server` failed (exit code 1)
```
