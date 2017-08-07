From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Mon, 07 Aug 2017 07:46:35 +0000
Message-ID: <27967.c320593145@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320593145
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yes! You are certainly right. This is the output from `lxc info`:

```
# lxc info
config: {}
api_extensions: []
api_status: stable
api_version: "1.0"
auth: trusted
public: false
environment:
  addresses: []
  architectures:
  - x86_64
  - i686
  certificate: |
    -----BEGIN CERTIFICATE-----
    [...]
    -----END CERTIFICATE-----
  certificate_fingerprint: ...
  driver: lxc
  driver_version: 2.0.8
  kernel: Linux
  kernel_architecture: x86_64
  kernel_version: 4.9.40
  server: lxd
  server_pid: 898
  server_version: 2.0.2
  storage: dir
  storage_version: ""
```

So the server version is **2.0.2**, which is a version from stable channel. Seems like I have ended up with two versions installed in my system. The older one is probably used by Systemd to start a server, but when I execute commands the newer one is being used. Now I need to figure out how to clean up this mess.
