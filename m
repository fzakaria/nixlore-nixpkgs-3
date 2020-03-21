From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sat, 21 Mar 2020 22:31:44 +0000
Message-ID: <49415.c602113919@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-602113919
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the `daemon-reload` the unit of the new generation is loaded, hence you execute `ExecStop` of the new version of the unit instead of the old one; which is wrong.


The current order is:

1. stop
2. activate configuration
3. (restart if opted in with `stopIfChanged = false` ; intead of stop)
4. daemon-reload
5. start

If you now move the stop after the daemon-reload, the wrong `ExecStop` is executed. To implement the behaviour of `ExecStop` in old generation and `ExecStart` in the new new, we _must_ do `stop` before `daemon-reload`

If you move it after the daemon-reload, there is no difference between `stop & start` and `restart`, except for transactionality.  **If you want to "stop and start" the service after `daemon-reload`, you can do that today by setting `stopIfChanged = false` on your systemd unit, and that's probably the fix you're looking for instead.**

Personally I wouldn't mind deprecating (or better documenting) this functionality, as its semantics are a bit confusing (https://github.com/NixOS/nixpkgs/issues/49528) and I never found a service where `restart` doesn't just simply work.


Edit:

I think a good example where things break is scipted networking. Where it's important that the `ExecStop` of the previous generation is executed before starting the `ExecStart` of the new generation
