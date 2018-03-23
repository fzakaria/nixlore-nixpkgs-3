From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes if "Remember Password" is checked
Date: Fri, 23 Mar 2018 17:38:53 +0000
Message-ID: <34844.c375745204@nixpkgs.nixlore.dev>
In-Reply-To: <34844@nixpkgs.nixlore.dev>
References: <34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34844#issuecomment-375745204
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lbodor if you have a way to unbreak `nativeOnly` please go ahead! The problem was that Steam segfaults with a gdb stacktrace being somewhere inside `libdbus-1.so`.

Running a separate dbus session is undesirable but we can have this excuse to finally make `buildFHSEnv` blacklist instead of whitelisting environment variables -- then `DBUS_SESSION_BUS_ADDRESS` would be propagated, problem solved. I'll see what I can do.

Generally I'd prefer to have `nativeOnly` working if only for `steam-run-native` which is very useful in general. Otherwise there's not that much breakage around vendor Steam Runtime actually (I don't remember any serious breakage for a long time actually) -- I don't think we should give up and move to snap just yet.
