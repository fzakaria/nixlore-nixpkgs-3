From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: changes to socket units don't restart
Date: Fri, 10 Dec 2021 14:02:25 +0000
Message-ID: <74899.c990998396@nixpkgs.nixlore.dev>
In-Reply-To: <74899@nixpkgs.nixlore.dev>
References: <74899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74899#issuecomment-990998396
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is the new approach that I came up with and that was discussed with @ajs124, @lovesegfault, @roberth, and @flokli to improve it even further. I really hope this solves all issues we had and that it provides a proper way to handle all edge cases.

So first off, there's a really easy case where the socket did not activate the service yet and something changed. We can restart just restart the socket if it changed and ignore all changes to the service file because it wasn't activated anyway. I don't think there's going to be any discussion about this detail of the implementation.

The hard part comes around when the service was already activated at the point of the switch. We have 3 cases we need to handle which is "service modified", "socket modified", and "both modified".
We can start with the easiest part that is just a plain modification of the service. If it has `reloadIfChanged` we can issue a reload of the service and we should be done. If it doesn't have `reloadIfChanged` we can stop it it has `restartIfChanged` set (this is where my old implementation lacked). We can ignore `stopIfChanged` in this case because it doesn't make sense.

When the socket is changed but the service is not we have to take a look at `restartIfChanged` of the service and do nothing because people don't expect the service to be stopped at all which we would have to do. If the service is allowed to be restarted (`restartIfChanged=true`) we can take a look at `stopIfChanged` because that's what we are going to do now. Since this is true by default it should just give you the new behaviour by default which is to stop the socket, stop the service, and start the socket afterwards. There is no other way to prevent races between the service being stopped and the socket being restarted. If people want to opt out of this downtime-introducing feature they can do that by setting `stopIfChanged=false`.

The last case is where both are changed. This is pretty similar to the "socket changed" case. If the service has `restartIfChanged=false`, do nothing yet again. Depending on `stopIfChanged` we can now decide what exactly to do next. If it is set to `true` (default), we can yet again stop the socket, stop the service, start the socket. If it is set to `false` however, we just stop (or reload if possible) the service and not do anything to the socket at all. This way the settings won't get applied to the socket but that might be preferrable in this case.

I hope this all makes sense (I was about to draw a diagram but I couldn't find a proper way) and I'm happy to receive feedback on whether this is the best way to go. Assuming I can implement this without any bugs this should finally give us the requested behaviour.
