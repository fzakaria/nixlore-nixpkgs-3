From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sclack: init at unstable-2019-07-15
Date: Fri, 07 Aug 2020 16:14:37 +0000
Message-ID: <72994.c670594789@nixpkgs.nixlore.dev>
In-Reply-To: <72994@nixpkgs.nixlore.dev>
References: <72994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72994#issuecomment-670594789
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir I have pushed a couple additional changes on top of the rebase

Unfortunately, there seem to have been some breaking changes in slackclient, and as sclack has not been updated in some time, it looks like there is some work that is needed to get it working with the [updated slackclient api](https://github.com/slackapi/python-slackclient/wiki/Migrating-to-2.x) (2.0+).

Here is what my changes produce when the program is configured with a valid `xoxs-` token (which I got with the method mentioned [here](https://danhughes.io/2020/04/scraping-slack-emojis-for-fun-and-profit/) but there are [multiple methods](https://github.com/erroneousboat/slack-term/wiki#running-slack-term-without-legacy-tokens):

```
Whoops, something went wrong:
api_call() got an unexpected keyword argument 'exclude_archived'
File "/nix/store/d5pgn8jwdkjl23mx79wddkgx7a2hjijp-python3.8-sclack-unstable-2019-07-15/bin/.sclack-wrapped", line 147, in component_did_mount
yield from self.mount_sidebar(executor)
File "/nix/store/d5pgn8jwdkjl23mx79wddkgx7a2hjijp-python3.8-sclack-unstable-2019-07-15/bin/.sclack-wrapped", line 152, in mount_sidebar
yield from asyncio.gather(
File "/nix/store/8hf2rpqx8fnx6a3jm9pvn0d40c065zxl-python3-3.8.3/lib/python3.8/concurrent/futures/thread.py", line 57, in run
result = self.fn(*self.args, **self.kwargs)
File "/nix/store/d5pgn8jwdkjl23mx79wddkgx7a2hjijp-python3.8-sclack-unstable-2019-07-15/lib/python3.8/site-packages/sclack/store.py", line 149, in load_channels
conversations = self.slack.api_call(
```

There is still an error around [store.py#L149](https://github.com/haskellcamargo/sclack/blob/4825249f9706ded585ac0d42ac7d86262fa14fd7/sclack/store.py#L149)
