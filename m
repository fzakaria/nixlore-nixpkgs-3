From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: init at 0.5.2
Date: Sat, 26 Oct 2019 14:05:38 +0000
Message-ID: <62744.r307527483@nixpkgs.nixlore.dev>
In-Reply-To: <62744@nixpkgs.nixlore.dev>
References: <62744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62744#pullrequestreview-307527483
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just deployed this to my matrix homeserver, created a discord bot and connected it to a discord guild where I'm admin. Unfortunately I didn't manage to bridge messages, I experienced the following issues by following (https://github.com/Half-Shot/matrix-appservice-discord#setting-up-discord):

* Getting the authorization URL (using the `addbot` script) doesn't work as it tries to fetch the discord client_id from the config (the value is empty by default here) and doesn't care about environment variables. Also it expects a `config.yaml` in `PWD`, so I had to manually copy `config.json` to `/tmp` and modify it there. While the `config.yaml` thing is IMHO an upstream bug (however we should report/fix this), we should probably add some sort of systemd unit or wrapper script that ensures that you get that URL without fiddling around too much on the remote system.

* After allowing the bot to access the discord channel (with a rather high set of permissions), I was unable to join any discord servers, additionally the following things appeared in the log:

  ```
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]: Oct-26 12:32:42.464 [UserSync] error: Failed to update user's profile Error: Error parsing server response: SyntaxError: Unexpected token < in JSON at position 0
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at /nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/matrix-js-sdk/src/http-api.js:834:23
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at handlerFn (/nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/matrix-js-sdk/src/http-api.js:775:21)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Request._callback (/nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/matrix-appservice-bridge/lib/components/client-fact>
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Request.self.callback (/nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/request/request.js:185:22)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Request.emit (events.js:198:13)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Request.<anonymous> (/nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/request/request.js:1161:10)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Request.emit (events.js:198:13)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at IncomingMessage.<anonymous> (/nix/store/jjdyzmplk1mfbp46kw9dn2a7nvlbv5f3-node_matrix-appservice-discord-0.5.2/lib/node_modules/matrix-appservice-discord/node_modules/request/request.js:1083:12)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at Object.onceWrapper (events.js:286:20)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at IncomingMessage.emit (events.js:203:15)
  Oct 26 12:32:42 matrix matrix-appservice-discord[11993]:     at endReadableNT (_stream_readable.js:1129:12)
   ```
* Also, we should probably drop the additional SQLite databases:

  ```
  Oct 26 13:33:02 matrix matrix-appservice-discord[13863]: Oct-26 13:33:02.540 [DiscordAS] warn: [DEPRECATED] The room store is now part of the SQL database.The config option roomStorePath no longer has any use.
  ```
