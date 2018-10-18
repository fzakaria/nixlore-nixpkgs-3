From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.1
Date: Thu, 18 Oct 2018 11:04:06 +0000
Message-ID: <48631.c430967313@nixpkgs.nixlore.dev>
In-Reply-To: <48631@nixpkgs.nixlore.dev>
References: <48631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48631#issuecomment-430967313
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann we hit some resource limit when having more cores on that machine:

```
runtime: failed to create new OS thread (have 12 already; errno=11)
runtime: may need to increase max user processes (ulimit -u)
fatal error: newosproc
```

Either memory or some process limit. I have seen this frequently on the aarch64 builder for go compilation.
