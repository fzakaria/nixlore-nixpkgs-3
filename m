From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Thu, 27 Sep 2018 22:01:21 +0000
Message-ID: <40434.c425257032@nixpkgs.nixlore.dev>
In-Reply-To: <40434@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#issuecomment-425257032
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be the place but since this is the latest change to the rspamd module I thought I might bring it up here. The socket activation code for rspamd doesn't work and can't be made to work until rspamd/rspamd#2035 is fixed.  See also #47421

Also the worker configuration needs to be changed to better reflect how rspamd works. I am planning on working on these changes to the worker configuration in the near future. But in essence the problem is that a configuration of:

```
workers.controller = {};
workers.controller2 = {
  type = "controller";
  bindSockets = ["localhost:11336" ];
};
```

results in the bad rspamd config of:

```
workers {
  type = "controller";
  .includes "$CONFDIR/worker-controller.inc"
  bind_socket = "localhost:11334";
}
workers "controller2" {
  type = "controller";
  bind_socket = "localhost:11336";
}
```

But the essence of what I am trying to do with my controller2 config (i.e. a second controller with a different password)  is actually possible with rspamd. The config just has to look like this:

```
workers {
  type = "controller";
  .includes "$CONFDIR/worker-controller.inc"
  bind_socket = "localhost:11334";
}
workers "controller" {
  bind_socket = "localhost:11336";
}
```
