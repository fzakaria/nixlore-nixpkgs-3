From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Fri, 03 May 2019 22:42:39 +0000
Message-ID: <60151.rc280949222@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r280949222
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "matrix-synapse.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mautrix-telegram";
> +        ExecStart = ''
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"

This type :
```
mai 04 00:38:50  mautrix-telegram[27892]: Traceback (most recent call last):
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/3b610fcg302df6bj2hlrfmzxnrb5sd5j-python3.7-mautrix-telegram-0.5.0/lib/python3.7/site-packages/mautrix_telegram/__main__.py", line 138, in <module>
mai 04 00:38:50  mautrix-telegram[27892]:     loop.run_until_complete(asyncio.gather(*startup_actions, loop=loop))                                                                         
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/0n8slcq8p5x31kc9hncabsqq9y3fpkzp-python3-3.7.3/lib/python3.7/asyncio/base_events.py", line 584, in run_until_complete         
mai 04 00:38:50  mautrix-telegram[27892]:     return future.result()
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/3b610fcg302df6bj2hlrfmzxnrb5sd5j-python3.7-mautrix-telegram-0.5.0/lib/python3.7/site-packages/mautrix_telegram/abstract_user.py", line 178, in ensure_started
mai 04 00:38:50  mautrix-telegram[27892]:     await self.start(delete_unless_authenticated=not even_if_no_session)                                                                         
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/3b610fcg302df6bj2hlrfmzxnrb5sd5j-python3.7-mautrix-telegram-0.5.0/lib/python3.7/site-packages/mautrix_telegram/user.py", line 168, in start
mai 04 00:38:50  mautrix-telegram[27892]:     await super().start()
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/3b610fcg302df6bj2hlrfmzxnrb5sd5j-python3.7-mautrix-telegram-0.5.0/lib/python3.7/site-packages/mautrix_telegram/abstract_user.py", line 168, in start
mai 04 00:38:50  mautrix-telegram[27892]:     self._init_client()
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/3b610fcg302df6bj2hlrfmzxnrb5sd5j-python3.7-mautrix-telegram-0.5.0/lib/python3.7/site-packages/mautrix_telegram/abstract_user.py", line 118, in _init_client
mai 04 00:38:50  mautrix-telegram[27892]:     proxy=self._proxy_settings)
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/dmgd30jav2fazayjvc3gzzqzmfawnbjn-python3.7-telethon-1.6.2/lib/python3.7/site-packages/telethon/client/telegrambaseclient.py", line 305, in __init__
mai 04 00:38:50  mautrix-telegram[27892]:     self._state = self.session.get_update_state(0)                                                                                               
mai 04 00:38:50  mautrix-telegram[27892]:   File "/nix/store/dpwmd64gvs487ipq27gph4d30frgplzi-python3.7-telethon-session-sqlalchemy-0.2.14/lib/python3.7/site-packages/alchemysession/core.py", line 41, in get_update_state
mai 04 00:38:50  mautrix-telegram[27892]:     date = datetime.datetime.utcfromtimestamp(date)                                                                                              
mai 04 00:38:50  mautrix-telegram[27892]: TypeError: an integer is required (got type str)
mai 04 00:38:50  systemd[1]: mautrix-telegram.service: Main process exited, code=exited, st
```
