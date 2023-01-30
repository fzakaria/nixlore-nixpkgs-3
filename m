From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Mon, 30 Jan 2023 06:21:00 +0000
Message-ID: <68489.c1408059443@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1408059443
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried switching to automatic-timezoned (`automatic-timezoned.enable = true;` instead of `localtime.enable = true;`) with similar results:

```
$ journalctl --output=cat --follow 
Service not used for 60 seconds. Shutting down..
geoclue.service: Deactivated successfully.
Error: MethodError(OwnedErrorName(ErrorName(Str(Owned("org.freedesktop.DBus.Error.NoReply")))), Some("Message recipient disconnected from message bus without replying"), Msg { type: Error, sender: UniqueName(Str(Borrowed("org.freedesktop.DBus"))), reply-serial: 2, body: Signature("s") })
automatic-timezoned.service: Main process exited, code=exited, status=1/FAILURE
automatic-timezoned.service: Failed with result 'exit-code'.
```

Setting `location.provider = "geoclue2";` in addition didn't seem to change anything.
