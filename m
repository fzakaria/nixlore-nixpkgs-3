From: "Skyfold" <Skyfold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh "packet_write_wait: Connection to <host> port: Broken pipe"
Date: Thu, 05 Mar 2020 23:15:03 +0000
Message-ID: <61632.c595493218@nixpkgs.nixlore.dev>
In-Reply-To: <61632@nixpkgs.nixlore.dev>
References: <61632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61632#issuecomment-595493218
X-GitHub-Login: Skyfold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue with vmware, not Nixos. The solution is to run `ssh -o IPQoS=throughput` as a workaround. This won't fix programs that rely on ssh and don't let you pass extra options, but that can be fixed by adding this to the top of your ssh config (~/.ssh/config):

```
Host *
    IPQoS=throughput # This is a workaround for vmware that was causing "Broken pipe" errors
```
