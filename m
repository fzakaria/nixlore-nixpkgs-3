From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Tue, 10 Jan 2017 21:57:42 +0000
Message-ID: <21416.rc95467001@nixpkgs.nixlore.dev>
In-Reply-To: <21416.rc94308222@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev> <21416.rc94308222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#discussion_r95467001
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos_test.py b/nixos/tests/mesos_test.py
> @@ -0,0 +1,72 @@
> [...]
> +
> +class NixosTestScheduler(Scheduler):
> +    def __init__(self):
> +        self.master_ip = sys.argv[1]
> +        self.download_uri = sys.argv[2]
> +
> +    def resourceOffers(self, driver, offers):
> +        log("XXX got resource offer")

Yeah, I'll make that change before merging.
