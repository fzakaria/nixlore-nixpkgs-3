From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_home-assistant:_0.109.6_=E2=86=92_0.110.1?=
Date: Wed, 20 May 2020 22:02:03 +0000
Message-ID: <88461.c631751224@nixpkgs.nixlore.dev>
In-Reply-To: <88461@nixpkgs.nixlore.dev>
References: <88461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88461#issuecomment-631751224
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are currently failing

```
hass: must succeed: curl --fail -H 'x-ha-access: some_secret' http://localhost:8123/api/
hass # [    9.852476] hass[750]: 2020-05-20 22:00:42 WARNING (MainThread) [homeassistant.components.http.ban] Login attempt or request with invalid authentication from 127.0.0.1
hass # curl: (22) The requested URL returned error: 401 Unauthorized
hass: output:
Test "Check that Home Assistant's web interface and API can be reached" failed with error: "command `curl --fail -H 'x-ha-access: some_secret' http://localhost:8123/api/` failed (exit code 22)"
error: command `curl --fail -H 'x-ha-access: some_secret' http://localhost:8123/api/` failed (exit code 22)
```

I've updated the request to `/states` to `/lovelace` since the states UI was dropped recently.
