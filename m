From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos module: add running tasks in service tests
Date: Mon, 24 Oct 2016 18:10:36 +0000
Message-ID: <19825.rc84748060@nixpkgs.nixlore.dev>
In-Reply-To: <19825.patch.b4cb9c381381@nixpkgs.nixlore.dev>
References: <19825@nixpkgs.nixlore.dev> <19825.patch.b4cb9c381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19825#discussion_r84748060
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mesos_test.py b/nixos/tests/mesos_test.py
> @@ -0,0 +1,62 @@
> [...]
> +        uri.value = self.download_uri
> +        task.command.value = "cat test.result"
> +        driver.launchTasks(offer.id, [task])
> +
> +    def statusUpdate(self, driver, update):
> +        if update.state == mesos_pb2.TASK_FAILED:
> +            driver.stop()      
> +            sys.exit(1)

Will this end up logging anything useful for debugging if it fails?
