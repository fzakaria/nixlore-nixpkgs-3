From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Sat, 26 Oct 2019 15:05:28 +0000
Message-ID: <62744.c546610831@nixpkgs.nixlore.dev>
In-Reply-To: <62744@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#issuecomment-546610831
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Getting the authorization URL (using the `addbot` script) doesn't work as it tries to fetch the discord client_id from the config (the value is empty by default here) and doesn't care about environment variables.

All this script does is [a bitwise or and a string concatenation](https://github.com/Half-Shot/matrix-appservice-discord/blob/master/src/util.ts#L164-L181) to generate a link which can be obtained on Discord's website. Though it's indeed quite inconvenient that the scripts ignore the environment variables. I opened an issue for this: https://github.com/Half-Shot/matrix-appservice-discord/issues/567

> Also it expects a `config.yaml` in `PWD`, so I had to manually copy `config.json` to `/tmp` and modify it there. While the `config.yaml` thing is IMHO an upstream bug (however we should report/fix this),

That's https://github.com/Half-Shot/matrix-appservice-discord/issues/507. This should be fixed (https://github.com/Half-Shot/matrix-appservice-discord/pull/508) for the next main release of the bridge.

> we should probably add some sort of systemd unit or wrapper script that ensures that you get that URL without fiddling around too much on the remote system.

All script tools are already wrapped. The configuration loading issues need to be fixed upstream though.

> * After allowing the bot to access the discord channel (with a rather high set of permissions), I was unable to join any discord servers, additionally the following things appeared in the log:
>   ```
>   Oct 26 12:32:42 matrix matrix-appservice-discord[11993]: Oct-26 12:32:42.464 [UserSync] error: Failed to update user's profile Error: Error parsing server response: SyntaxError: Unexpected token < in JSON at position 0
>   [SNIP]
>   ```
This probably comes from a configuration error. This could also be a new upstream bug :/

> * Also, we should probably drop the additional SQLite databases:
>   ```
>   Oct 26 13:33:02 matrix matrix-appservice-discord[13863]: Oct-26 13:33:02.540 [DiscordAS] warn: [DEPRECATED] The room store is now part of the SQL database.The config option roomStorePath no longer has any use.
>   ```
The two additional databases are deprecated since 0.5.0 but the parameters are still required. The bridge refuses to start without a value for those due to an upstream bug: https://github.com/Half-Shot/matrix-appservice-discord/issues/490
