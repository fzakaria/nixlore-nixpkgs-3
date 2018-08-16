From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 16 Aug 2018 15:27:26 +0000
Message-ID: <40399.c413585531@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-413585531
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tazjin I found a more serious limitation:

I added `datadog-agent` to `environment.systemPackages`, but I am not able to execute 

`datadog-agent` per https://docs.datadoghq.com/agent/troubleshooting/#send-a-flare. (i.e. it's not on the PATH). I think the package should be added to `environment.systemPackages` in the module with some additional modifications (perhaps the "core" part).
