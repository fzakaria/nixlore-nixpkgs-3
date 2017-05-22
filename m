From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Mon, 22 May 2017 09:10:32 +0000
Message-ID: <25857.c303043864@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-303043864
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting the service with package elasticsearch5 it fails after a brief moment:
```max file descriptors [4096] for elasticsearch process is too low, increase to at least [65536]```
Putting a ```LimitNOFILE = "1024000";``` into the serviceConfig fixes that issue. I believe that this is also safe for elastic 2.x.

Another issues that comes up is: ```max virtual memory areas vm.max_map_count [65530] is too low, increase to at least [262144]```
