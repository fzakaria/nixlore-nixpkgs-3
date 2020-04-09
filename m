From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Thu, 09 Apr 2020 12:55:33 +0000
Message-ID: <33661.c611512196@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-611512196
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree this is desired behaviour in call cases and I think the desired effect can already be achieved without modifying our activation logic. 

 If you want the service to never be started without the socket also starting you should set `Requires=mysocket.socket` on your service..

If you want the service to restart everytime the socket restarts you should set `PartOf=mysocket.socket` on the service. 


 However interestingly this will mess with things
because it uses systemd directly to restart the unit which ignores any `stopIfChanged` settings we have in our activaiton logic. Hmpph  (we really should get rid of this `stopIfChanged` stuff in my opinion)...

I'm now not sure what to do here
