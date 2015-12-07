From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker network / socket issues
Date: Mon, 07 Dec 2015 17:06:06 +0000
Message-ID: <11478.c162594372@nixpkgs.nixlore.dev>
In-Reply-To: <11478@nixpkgs.nixlore.dev>
References: <11478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11478#issuecomment-162594372
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `socketActivation = false` fixes it. With it enabled, I get this in the logs:

```
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.275389920+01:00" level=warning msg="Your kernel does not support kernel memory limit."
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.275565255+01:00" level=warning msg="Your kernel does not support cgroup cfs period"
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.275603085+01:00" level=warning msg="Your kernel does not support cgroup cfs quotas"
Dec 07 18:02:44 thinkpad systemd[1]: libcontainer-4948-systemd-test-default-dependencies.scope: Scope has no PIDs. Refusing.
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.281643862+01:00" level=info msg="Loading containers: start."
Dec 07 18:02:44 thinkpad docker[4948]: ..........................................................................................................................................................................
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.324232824+01:00" level=info msg="Loading containers: done."
Dec 07 18:02:44 thinkpad docker[4948]: time="2015-12-07T18:02:44.324258519+01:00" level=info msg="Daemon has completed initialization"
```

Wondering if the `Scope has no PIDs. Refusing.` error is related.
@lethalman
